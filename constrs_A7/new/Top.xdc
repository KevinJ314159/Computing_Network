

set_property IOSTANDARD LVCMOS15 [get_ports I_SYS_RESET]
set_property PACKAGE_PIN T6 [get_ports I_SYS_RESET]

set_property PACKAGE_PIN W5 [get_ports O_LED]
set_property IOSTANDARD LVCMOS15 [get_ports O_LED]

set_property PACKAGE_PIN E14 [get_ports {O_DEBUG_LED[0]}]
set_property PACKAGE_PIN E13 [get_ports {O_DEBUG_LED[1]}]
set_property PACKAGE_PIN D15 [get_ports {O_DEBUG_LED[2]}]
set_property PACKAGE_PIN D14 [get_ports {O_DEBUG_LED[3]}]
set_property IOSTANDARD LVCMOS25 [get_ports {O_DEBUG_LED[*]}]



set_false_path -from [get_ports I_SYS_RESET]
set_false_path -to [get_ports O_LED]
set_false_path -to [get_ports {O_DEBUG_LED[*]}]


create_clock -period 5.000 [get_ports I_SYS_CLK_P]
set_property IOSTANDARD DIFF_SSTL15 [get_ports I_SYS_CLK_P]
set_property IOSTANDARD DIFF_SSTL15 [get_ports I_SYS_CLK_N]
set_property PACKAGE_PIN R4 [get_ports I_SYS_CLK_P]
set_property PACKAGE_PIN T4 [get_ports I_SYS_CLK_N]





