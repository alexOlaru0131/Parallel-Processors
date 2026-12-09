use esp_idf_sys as sys;

pub fn check_for_error(result: i32, operation: &str) {
    if result != 0 {
        panic!("{operation} failed with ESP-IDF error {result}");
    }
}

pub fn set_gpio(gpio: i32, initial_level: u32) {
    unsafe {
        check_for_error(
            sys::gpio_set_direction(gpio, sys::gpio_mode_t_GPIO_MODE_OUTPUT),
            "gpio_set_direction",
        );
        check_for_error(sys::gpio_set_level(gpio, initial_level), "gpio_set_level");
    }
}
