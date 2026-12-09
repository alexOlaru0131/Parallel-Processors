pub mod algorithms;
pub mod config;
pub mod dma;
pub mod gpio;
pub mod spi;

use crate::algorithms::*;
use crate::config::*;
use crate::dma::*;
use crate::gpio::*;
use crate::spi::*;

use esp_idf_sys as sys;
use std::thread;

fn main() {
    sys::link_patches();

    set_gpio(READY_GPIO, 0);
    set_gpio(LED_GPIO, 1_u32 - LED_ACTIVE_LEVEL);

    let mut bus = sys::spi_bus_config_t::default();
    bus.__bindgen_anon_1 = sys::spi_bus_config_t__bindgen_ty_1 {
        mosi_io_num: MOSI_GPIO,
    };
    bus.__bindgen_anon_2 = sys::spi_bus_config_t__bindgen_ty_2 {
        miso_io_num: MISO_GPIO,
    };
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
    slave.mode = 0;
    slave.post_setup_cb = Some(transaction_armed);
    slave.post_trans_cb = Some(transaction_done);

    unsafe {
        check_for_error(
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
        if !transfer(&idle, &mut request) {
            continue;
        }

        transfer(&request, &mut discarded);
    }
}
