

create_clock -period 8.000 -name SFP_REFCLK [get_ports I_SFP_CLK_P]

set_property PACKAGE_PIN F6 [get_ports I_SFP_CLK_P]
set_property PACKAGE_PIN E6 [get_ports I_SFP_CLK_N]

# set_false_path -to [get_pins -hier *Aurora_cdc_to*/D]
set_false_path -to [get_pins -filter {REF_PIN_NAME=~*D} -of_objects [get_cells -hierarchical -filter {NAME =~ *aurora_8b10b_5g_cdc_to*}]]


set_property PACKAGE_PIN A8 [get_ports {I_SFP_RX_N[0]}]
set_property PACKAGE_PIN B8 [get_ports {I_SFP_RX_P[0]}]
set_property PACKAGE_PIN A4 [get_ports {O_SFP_TX_N[0]}]
set_property PACKAGE_PIN B4 [get_ports {O_SFP_TX_P[0]}]
set_property PACKAGE_PIN C11 [get_ports {I_SFP_RX_N[1]}]
set_property PACKAGE_PIN D11 [get_ports {I_SFP_RX_P[1]}]
set_property PACKAGE_PIN C5 [get_ports {O_SFP_TX_N[1]}]
set_property PACKAGE_PIN D5 [get_ports {O_SFP_TX_P[1]}]




