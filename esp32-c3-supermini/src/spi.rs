use crate::config::*;
use crate::dma::*;
use crate::gpio::*;

use esp_idf_sys as sys;
use std::ffi::c_void;

pub unsafe extern "C" fn transaction_armed(_: *mut sys::spi_slave_transaction_t) {
    unsafe {
        sys::gpio_set_level(LED_GPIO, LED_ACTIVE_LEVEL);
        sys::gpio_set_level(READY_GPIO, 1);
    }
}

pub unsafe extern "C" fn transaction_done(_: *mut sys::spi_slave_transaction_t) {
    unsafe {
        sys::gpio_set_level(READY_GPIO, 0);
        sys::gpio_set_level(LED_GPIO, 1 - LED_ACTIVE_LEVEL);
    }
}

pub fn transfer(tx: &DmaBuffer, rx: &mut DmaBuffer) -> bool {
    let mut transaction = sys::spi_slave_transaction_t {
        length: DMA_BYTES * 8,
        tx_buffer: tx.0.as_ptr().cast::<c_void>(),
        rx_buffer: rx.0.as_mut_ptr().cast::<c_void>(),
        ..Default::default()
    };
    unsafe {
        check_for_error(
            sys::spi_slave_transmit(sys::spi_host_device_t_SPI2_HOST, &mut transaction, u32::MAX),
            "spi_slave_transmit",
        );
    }
    if transaction.trans_len != FRAME_BITS {
        eprintln!("Expected {FRAME_BITS} bits, got {}", transaction.trans_len);
        return false;
    }
    true
}
