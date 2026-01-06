############################
# 200 MHz Differential System Clock (AC701)
############################
set_property PACKAGE_PIN E5 [get_ports clk_p]
set_property PACKAGE_PIN D5 [get_ports clk_n]
set_property IOSTANDARD LVDS [get_ports {clk_p clk_n}]

create_clock -name sys_clk -period 5.000 [get_ports clk_p]


############################
# Push Button Reset
############################
set_property PACKAGE_PIN D9 [get_ports reset]
set_property IOSTANDARD LVCMOS33 [get_ports reset]

############################
# LEDs
############################
set_property PACKAGE_PIN H5  [get_ports {led[0]}]
set_property PACKAGE_PIN J5  [get_ports {led[1]}]
set_property PACKAGE_PIN T9  [get_ports {led[2]}]
set_property PACKAGE_PIN T10 [get_ports {led[3]}]

set_property IOSTANDARD LVCMOS33 [get_ports led]
