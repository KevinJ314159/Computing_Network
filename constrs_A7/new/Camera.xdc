

#MIPI 0
set_property IOSTANDARD LVCMOS25 [get_ports I_MIPI_0_CLK_LP_RXN]
set_property IOSTANDARD LVCMOS25 [get_ports I_MIPI_0_CLK_LP_RXP]
set_property IOSTANDARD LVCMOS25 [get_ports {I_MIPI_0_Data_LP_RXN[*]}]
set_property IOSTANDARD LVCMOS25 [get_ports {I_MIPI_0_Data_LP_RXP[*]}]
set_property IOSTANDARD LVDS_25 [get_ports I_MIPI_0_CLK_HS_RXP]
set_property IOSTANDARD LVDS_25 [get_ports I_MIPI_0_CLK_HS_RXN]
set_property IOSTANDARD LVDS_25 [get_ports {I_MIPI_0_Data_HS_RXN[*]}]
set_property IOSTANDARD LVDS_25 [get_ports {I_MIPI_0_Data_HS_RXP[*]}]
set_property PULLDOWN true [get_ports {I_MIPI_0_Data_LP_RXN[3]}]
set_property PULLDOWN true [get_ports {I_MIPI_0_Data_LP_RXN[2]}]
set_property PULLDOWN true [get_ports {I_MIPI_0_Data_LP_RXN[1]}]
set_property PULLDOWN true [get_ports {I_MIPI_0_Data_LP_RXN[0]}]
set_property PULLDOWN true [get_ports {I_MIPI_0_Data_LP_RXP[3]}]
set_property PULLDOWN true [get_ports {I_MIPI_0_Data_LP_RXP[2]}]
set_property PULLDOWN true [get_ports {I_MIPI_0_Data_LP_RXP[1]}]
set_property PULLDOWN true [get_ports {I_MIPI_0_Data_LP_RXP[0]}]


set_property PACKAGE_PIN J20 [get_ports I_MIPI_0_CLK_LP_RXP]
set_property PACKAGE_PIN J21 [get_ports I_MIPI_0_CLK_LP_RXN]
set_property PACKAGE_PIN J14 [get_ports {I_MIPI_0_Data_LP_RXP[0]}]
set_property PACKAGE_PIN H14 [get_ports {I_MIPI_0_Data_LP_RXN[0]}]
set_property PACKAGE_PIN J15 [get_ports {I_MIPI_0_Data_LP_RXP[1]}]
set_property PACKAGE_PIN H15 [get_ports {I_MIPI_0_Data_LP_RXN[1]}]
set_property PACKAGE_PIN K13 [get_ports {I_MIPI_0_Data_LP_RXP[2]}]
set_property PACKAGE_PIN K14 [get_ports {I_MIPI_0_Data_LP_RXN[2]}]
set_property PACKAGE_PIN H13 [get_ports {I_MIPI_0_Data_LP_RXP[3]}]
set_property PACKAGE_PIN G13 [get_ports {I_MIPI_0_Data_LP_RXN[3]}]

set_property PACKAGE_PIN J19 [get_ports I_MIPI_0_CLK_HS_RXP]
set_property PACKAGE_PIN H19 [get_ports I_MIPI_0_CLK_HS_RXN]
create_clock -period 10.000 [get_ports I_MIPI_0_CLK_HS_RXP]

set_property PACKAGE_PIN K21 [get_ports {I_MIPI_0_Data_HS_RXP[0]}]
set_property PACKAGE_PIN K22 [get_ports {I_MIPI_0_Data_HS_RXN[0]}]
set_property PACKAGE_PIN J22 [get_ports {I_MIPI_0_Data_HS_RXP[1]}]
set_property PACKAGE_PIN H22 [get_ports {I_MIPI_0_Data_HS_RXN[1]}]
set_property PACKAGE_PIN N22 [get_ports {I_MIPI_0_Data_HS_RXP[2]}]
set_property PACKAGE_PIN M22 [get_ports {I_MIPI_0_Data_HS_RXN[2]}]
set_property PACKAGE_PIN H20 [get_ports {I_MIPI_0_Data_HS_RXP[3]}]
set_property PACKAGE_PIN G20 [get_ports {I_MIPI_0_Data_HS_RXN[3]}]

#MIPI 1
set_property IOSTANDARD LVCMOS25 [get_ports I_MIPI_1_CLK_LP_RXN]
set_property IOSTANDARD LVCMOS25 [get_ports I_MIPI_1_CLK_LP_RXP]
set_property IOSTANDARD LVCMOS25 [get_ports {I_MIPI_1_Data_LP_RXN[*]}]
set_property IOSTANDARD LVCMOS25 [get_ports {I_MIPI_1_Data_LP_RXP[*]}]
set_property IOSTANDARD LVDS_25 [get_ports I_MIPI_1_CLK_HS_RXP]
set_property IOSTANDARD LVDS_25 [get_ports I_MIPI_1_CLK_HS_RXN]
set_property IOSTANDARD LVDS_25 [get_ports {I_MIPI_1_Data_HS_RXN[*]}]
set_property IOSTANDARD LVDS_25 [get_ports {I_MIPI_1_Data_HS_RXP[*]}]
set_property PULLDOWN true [get_ports {I_MIPI_1_Data_LP_RXN[3]}]
set_property PULLDOWN true [get_ports {I_MIPI_1_Data_LP_RXN[2]}]
set_property PULLDOWN true [get_ports {I_MIPI_1_Data_LP_RXN[1]}]
set_property PULLDOWN true [get_ports {I_MIPI_1_Data_LP_RXN[0]}]
set_property PULLDOWN true [get_ports {I_MIPI_1_Data_LP_RXP[3]}]
set_property PULLDOWN true [get_ports {I_MIPI_1_Data_LP_RXP[2]}]
set_property PULLDOWN true [get_ports {I_MIPI_1_Data_LP_RXP[1]}]
set_property PULLDOWN true [get_ports {I_MIPI_1_Data_LP_RXP[0]}]


set_property PACKAGE_PIN L19 [get_ports I_MIPI_1_CLK_LP_RXP]
set_property PACKAGE_PIN L20 [get_ports I_MIPI_1_CLK_LP_RXN]
set_property PACKAGE_PIN L14 [get_ports {I_MIPI_1_Data_LP_RXP[0]}]
set_property PACKAGE_PIN L15 [get_ports {I_MIPI_1_Data_LP_RXN[0]}]
set_property PACKAGE_PIN L16 [get_ports {I_MIPI_1_Data_LP_RXP[1]}]
set_property PACKAGE_PIN K16 [get_ports {I_MIPI_1_Data_LP_RXN[1]}]
set_property PACKAGE_PIN M15 [get_ports {I_MIPI_1_Data_LP_RXP[2]}]
set_property PACKAGE_PIN M16 [get_ports {I_MIPI_1_Data_LP_RXN[2]}]
set_property PACKAGE_PIN K17 [get_ports {I_MIPI_1_Data_LP_RXP[3]}]
set_property PACKAGE_PIN J17 [get_ports {I_MIPI_1_Data_LP_RXN[3]}]

set_property PACKAGE_PIN K18 [get_ports I_MIPI_1_CLK_HS_RXP]
set_property PACKAGE_PIN K19 [get_ports I_MIPI_1_CLK_HS_RXN]
create_clock -period 10.000 [get_ports I_MIPI_1_CLK_HS_RXP]

set_property PACKAGE_PIN N20 [get_ports {I_MIPI_1_Data_HS_RXP[0]}]
set_property PACKAGE_PIN M20 [get_ports {I_MIPI_1_Data_HS_RXN[0]}]
set_property PACKAGE_PIN M21 [get_ports {I_MIPI_1_Data_HS_RXP[1]}]
set_property PACKAGE_PIN L21 [get_ports {I_MIPI_1_Data_HS_RXN[1]}]

set_property PACKAGE_PIN N18 [get_ports {I_MIPI_1_Data_HS_RXP[2]}]
set_property PACKAGE_PIN N19 [get_ports {I_MIPI_1_Data_HS_RXN[2]}]
set_property PACKAGE_PIN H17 [get_ports {I_MIPI_1_Data_HS_RXP[3]}]
set_property PACKAGE_PIN H18 [get_ports {I_MIPI_1_Data_HS_RXN[3]}]



#IIC interface
set_property IOSTANDARD LVCMOS25 [get_ports O_MIPI_0_CSI_RSTN]
set_property IOSTANDARD LVCMOS25 [get_ports IO_MIPI_0_CMOS_SDA]
set_property IOSTANDARD LVCMOS25 [get_ports O_MIPI_0_CMOS_SCL]
set_property PACKAGE_PIN M18 [get_ports O_MIPI_0_CSI_RSTN]
set_property PACKAGE_PIN M13 [get_ports O_MIPI_0_CMOS_SCL]
set_property PACKAGE_PIN L13 [get_ports IO_MIPI_0_CMOS_SDA]

set_property IOSTANDARD LVCMOS25 [get_ports O_MIPI_1_CSI_RSTN]
set_property IOSTANDARD LVCMOS25 [get_ports IO_MIPI_1_CMOS_SDA]
set_property IOSTANDARD LVCMOS25 [get_ports O_MIPI_1_CMOS_SCL]
set_property PACKAGE_PIN G21 [get_ports O_MIPI_1_CSI_RSTN]
set_property PACKAGE_PIN D21 [get_ports O_MIPI_1_CMOS_SCL]
set_property PACKAGE_PIN E21 [get_ports IO_MIPI_1_CMOS_SDA]



