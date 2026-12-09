# PMOD - JE
set_property -dict {PACKAGE_PIN V12 IOSTANDARD LVCMOS33} [get_ports {worker_ready_0[0]}]; # ready - 1
set_property -dict {PACKAGE_PIN W16 IOSTANDARD LVCMOS33} [get_ports {cs_n_0}];            # cs - 2
set_property -dict {PACKAGE_PIN J15 IOSTANDARD LVCMOS33} [get_ports {miso_0}];            # miso - 3
set_property -dict {PACKAGE_PIN U17 IOSTANDARD LVCMOS33} [get_ports {mosi_0}];            # mosi - 8
set_property -dict {PACKAGE_PIN T17 IOSTANDARD LVCMOS33} [get_ports {sclk_0}];            # sclk - 9

# PMOD - JD
set_property -dict {PACKAGE_PIN T14 IOSTANDARD LVCMOS33} [get_ports {worker_ready_0[1]}]; # ready - 1
set_property -dict {PACKAGE_PIN T15 IOSTANDARD LVCMOS33} [get_ports {cs_n_1}];            # cs - 2
set_property -dict {PACKAGE_PIN P14 IOSTANDARD LVCMOS33} [get_ports {miso_1}];            # miso - 3
set_property -dict {PACKAGE_PIN U15 IOSTANDARD LVCMOS33} [get_ports {mosi_1}];            # mosi - 8
set_property -dict {PACKAGE_PIN V17 IOSTANDARD LVCMOS33} [get_ports {sclk_1}];            # sclk - 9

# PMOD - JC
set_property -dict {PACKAGE_PIN V15 IOSTANDARD LVCMOS33} [get_ports {worker_ready_0[2]}]; # ready - 1
set_property -dict {PACKAGE_PIN W15 IOSTANDARD LVCMOS33} [get_ports {cs_n_2}];            # cs - 2
set_property -dict {PACKAGE_PIN T11 IOSTANDARD LVCMOS33} [get_ports {miso_2}];            # miso - 3
set_property -dict {PACKAGE_PIN Y14 IOSTANDARD LVCMOS33} [get_ports {mosi_2}];            # mosi - 8
set_property -dict {PACKAGE_PIN T12 IOSTANDARD LVCMOS33} [get_ports {sclk_2}];            # sclk - 9

# WORKER LEDS
set_property -dict {PACKAGE_PIN D18 IOSTANDARD LVCMOS33} [get_ports {task_led_0[0]}];
set_property -dict {PACKAGE_PIN G14 IOSTANDARD LVCMOS33} [get_ports {task_led_0[1]}];
set_property -dict {PACKAGE_PIN M15 IOSTANDARD LVCMOS33} [get_ports {task_led_0[2]}];

# RGB LED
set_property -dict {PACKAGE_PIN V16 IOSTANDARD LVCMOS33} [get_ports {rgb_led_0[2]}];
set_property -dict {PACKAGE_PIN F17 IOSTANDARD LVCMOS33} [get_ports {rgb_led_0[1]}];
set_property -dict {PACKAGE_PIN M17 IOSTANDARD LVCMOS33} [get_ports {rgb_led_0[0]}];