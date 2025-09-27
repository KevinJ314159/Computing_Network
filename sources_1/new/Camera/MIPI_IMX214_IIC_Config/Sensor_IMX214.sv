/************************************************************************************
 Company:             
 Author:             han
 Author Email:        sciencefuture@163.com
 Create Date:        2021-07-08
 Module Name:        
 HDL Type:        Verilog HDL
 Description: 

    Byte1 Byte2 
    PD FLAG D9 D8 D7 D6 D5 D4 D3 D2 D1 D0 S3 S2 S1 S0

PD : Power down mode
1: Power down mode (active high) 
 0: Normal operation mode 
FLAG : FLAG must keep “L�? at writing operation.
D[9:0] : Data input 
 Output current = (D[9:0]/1023) X 120mA 
 Max current = 120mA +/- 5%

S[3:2] : Codes per step 
S[3:2] Codes per step 
0 0 (no SRC) �? direct driving 
1 1 
2 2 
3 4 
S[1:0] : Step period 
SRCT[1:0] Period [us] 
0 80 
1 160 
2 320 
3 640


 Additional Comments: 

************************************************************************************/


module Sensor_IMX214(
    input       i_clk,
    input       i_rst_n,
    input       i_flag,

    input        [15:0]   REG_ANA_Gain_Global,
    input        [15:0]   REG_DIG_Gain_GR,
    input        [15:0]   REG_DIG_Gain_R,
    input        [15:0]   REG_DIG_Gain_B,
    input        [15:0]   REG_DIG_Gain_GB,
    input        [15:0]   REG_Fine_Integration_Time,
    input        [15:0]   REG_Coarse_Integration_Time,


    input                i_config_ready,    //i2c config data
    output                o_config_ready_ack,    //i2c config data
    input        [15:0]    i_config_data,    //i2c config data

    output      o_cmos_scl,
    inout       io_cmos_sda,
    output      o_cmos_xclk

    );

assign o_cmos_xclk=i_clk;


logic    [9:0]    camera_update_user_index;
logic    [23:0]   camera_update_user_data;
logic    [9:0]    camera_update_user_size;      

I2C_IMX214_RAW10_Config_User  u_I2C_IMX214_RAW10_Config_User (
    .REG_ANA_Gain_Global            ( REG_ANA_Gain_Global   ),
    .REG_DIG_Gain_GR                ( REG_DIG_Gain_GR       ),
    .REG_DIG_Gain_R                 ( REG_DIG_Gain_R        ),
    .REG_DIG_Gain_B                 ( REG_DIG_Gain_B        ),
    .REG_DIG_Gain_GB                ( REG_DIG_Gain_GB       ),
    .REG_Fine_Integration_Time      ( REG_Fine_Integration_Time     ),
    .REG_Coarse_Integration_Time    ( REG_Coarse_Integration_Time   ),

    .LUT_INDEX                      ( camera_update_user_index             ),
    .LUT_DATA                       ( camera_update_user_data              ),
    .LUT_SIZE                       ( camera_update_user_size              )
);

logic    [9:0]    camera_update_config_index;
logic    [23:0]   camera_update_config_data;
logic    [9:0]    camera_update_config_size;      

I2C_IMX214_RAW10_Config    u_I2C_IMX214_RAW10_Config
(
    .LUT_INDEX       (camera_update_config_index),
    .LUT_DATA        (camera_update_config_data),
    .LUT_SIZE        (camera_update_config_size)
);       



/*************************************************************************
                
**************************************************************************/


logic    [9:0]    i2c_config_index;
logic    [23:0]   i2c_config_data;
logic    [9:0]    i2c_config_size;      

always @(*)
begin
    if(i_flag==0)
    begin
        camera_update_config_index=i2c_config_index;
        i2c_config_data   =camera_update_config_data;
        i2c_config_size   =camera_update_config_size;
    end
    else
    begin
        camera_update_user_index=i2c_config_index;
        i2c_config_data   =camera_update_user_data;
        i2c_config_size   =camera_update_user_size;
    end
end

/*************************************************************************
                
**************************************************************************/

logic [1:0] Codes_Per_Step;
logic [1:0] Step_Period;

assign Codes_Per_Step=0;//direct driving
assign Step_Period=0;//80us

Interface_IIC
#(
    .CLK_FREQ    (25_000_000),    //100 MHz
    .I2C_FREQ    (100_000)        //10 KHz(<= 400KHz)
)
Interface_IIC
(
    .clk                (i_clk),
    .rst_n                (i_rst_n),

    .i2c_config_data_ready               ( i_config_ready                ),
    .i2c_config_data_ready_ack             ( o_config_ready_ack ),
    // .i2c_config_data_with_8bit_address   ( {8'h18,2'd0,i_config_data,Codes_Per_Step,Step_Period}     ),            
    .i2c_config_data_with_8bit_address   ( {8'h18,i_config_data}     ),            
            
    .i2c_sclk(o_cmos_scl),//            (cmos_sclk),    
    .i2c_sdat(io_cmos_sda),//            (cmos_sdat),

    .i2c_config_index    (i2c_config_index),    //i2c config logic index, read 2 logic and write xx logic
    .i2c_config_data_with_16bit_address    ({8'h20, i2c_config_data}),    //i2c config data
    .i2c_config_size    (i2c_config_size),    //i2c config data counte
    .i2c_config_done    (i2c_config_done)    //i2c config timing complete
);
       


endmodule
