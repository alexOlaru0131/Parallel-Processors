use std::{ffi::c_void, thread, time::Duration};

use esp_idf_sys as sys;

const LED_GPIO: i32 = 0;
const READY_GPIO: i32 = 21;
const SCLK_GPIO: i32 = 4;
const MISO_GPIO: i32 = 5;
const MOSI_GPIO: i32 = 6;
const CS_GPIO: i32 = 7;
const FRAME_BYTES: usize = 100;
const FRAME_BITS: usize = FRAME_BYTES * 8;
// Leave space for an extra DMA word so overlong frames cannot look valid.
const DMA_BYTES: usize = FRAME_BYTES + 4;
const PROCESSING_PAUSE: Duration = Duration::from_millis(300);
const LED_ACTIVE_LEVEL: u32 = 1;

// IDF's SPI DMA needs buffers aligned to a 32-bit boundary.
#[repr(align(4))]
struct DmaBuffer([u8; DMA_BYTES]);

fn check_idf(result: i32, operation: &str) {
    if result != 0 {
        panic!("{operation} failed with ESP-IDF error {result}");
    }
}

fn configure_output(gpio: i32, initial_level: u32) {
    unsafe {
        check_idf(
            sys::gpio_set_direction(gpio, sys::gpio_mode_t_GPIO_MODE_OUTPUT),
            "gpio_set_direction",
        );
        check_idf(sys::gpio_set_level(gpio, initial_level), "gpio_set_level");
    }
}

// ESP-IDF calls this after loading the registers and starting the slave.
unsafe extern "C" fn transaction_armed(_: *mut sys::spi_slave_transaction_t) {
    unsafe {
        sys::gpio_set_level(LED_GPIO, LED_ACTIVE_LEVEL);
        sys::gpio_set_level(READY_GPIO, 1);
    }
}

// Deassert READY on frame completion before returning ownership to the task.
unsafe extern "C" fn transaction_done(_: *mut sys::spi_slave_transaction_t) {
    unsafe {
        sys::gpio_set_level(READY_GPIO, 0);
        sys::gpio_set_level(LED_GPIO, 1 - LED_ACTIVE_LEVEL);
    }
}

fn transfer(tx: &DmaBuffer, rx: &mut DmaBuffer) -> bool {
    let mut transaction = sys::spi_slave_transaction_t {
        length: DMA_BYTES * 8,
        tx_buffer: tx.0.as_ptr().cast::<c_void>(),
        rx_buffer: rx.0.as_mut_ptr().cast::<c_void>(),
        ..Default::default()
    };
    unsafe {
        check_idf(
            sys::spi_slave_transmit(
                sys::spi_host_device_t_SPI2_HOST,
                &mut transaction,
                u32::MAX,
            ),
            "spi_slave_transmit",
        );
    }
    if transaction.trans_len != FRAME_BITS {
        eprintln!("Expected {FRAME_BITS} SPI bits, got {}", transaction.trans_len);
        return false;
    }
    true
}

fn main() {
    sys::link_patches();

    // READY=0 prevents the task router from starting before the SPI slave is armed.
    configure_output(READY_GPIO, 0);
    configure_output(LED_GPIO, 1_u32 - LED_ACTIVE_LEVEL);

    let mut bus = sys::spi_bus_config_t::default();
    bus.__bindgen_anon_1 = sys::spi_bus_config_t__bindgen_ty_1 { mosi_io_num: MOSI_GPIO };
    bus.__bindgen_anon_2 = sys::spi_bus_config_t__bindgen_ty_2 { miso_io_num: MISO_GPIO };
    bus.sclk_io_num = SCLK_GPIO;
    bus.__bindgen_anon_3 = sys::spi_bus_config_t__bindgen_ty_3 { quadwp_io_num: -1 };
    bus.__bindgen_anon_4 = sys::spi_bus_config_t__bindgen_ty_4 { quadhd_io_num: -1 };
    bus.data4_io_num = -1;
    bus.data5_io_num = -1;
    bus.data6_io_num = -1;
    bus.data7_io_num = -1;
    bus.max_transfer_sz = DMA_BYTES as i32;

    let mut slave = sys::spi_slave_interface_config_t::default();
    slave.spics_io_num = CS_GPIO;
    slave.queue_size = 1;
    slave.mode = 0; // SPI mode 0, MSB first.
    slave.post_setup_cb = Some(transaction_armed);
    slave.post_trans_cb = Some(transaction_done);

    unsafe {
        check_idf(
            sys::spi_slave_initialize(
                sys::spi_host_device_t_SPI2_HOST,
                &bus,
                &slave,
                sys::spi_common_dma_t_SPI_DMA_CH_AUTO,
            ),
            "spi_slave_initialize",
        );
    }

    let idle = DmaBuffer([0; DMA_BYTES]);
    let mut request = DmaBuffer([0; DMA_BYTES]);
    let mut discarded = DmaBuffer([0; DMA_BYTES]);

    loop {
        // Phase 1: receive 100 bytes. MISO is ignored while the request arrives.
        if !transfer(&idle, &mut request) {
            continue;
        }

        // Echo the request after a visible worker-busy pause.
        thread::sleep(PROCESSING_PAUSE);
        // Phase 2: the Zybo sends 100 dummy bytes to clock this 100-byte reply out.
        transfer(&request, &mut discarded);
    }
}
