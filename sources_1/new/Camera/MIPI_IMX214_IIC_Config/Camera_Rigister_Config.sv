/************************************************************************************
 Company:             
 Author:             han
 Author Email:       sciencefuture@163.com
 Create Date:        2022-08-01
 Module Name:        
 HDL Type:        Verilog HDL
 Description: 
    
    
 Additional Comments: 

************************************************************************************/

module Camera_Rigister_Config(
    input               i_clk,
    input               i_rst_n,

    input               i_camera_config_ready,
    input [1023:0]      i_camera_config_value,

    output              o_cmos_scl_0,
    inout               io_cmos_sda_0,    
    output              o_cmos_scl_1,
    inout               io_cmos_sda_1   
    );



logic System_Init_Done;

Common_System_Initial  u_Common_System_Initial_Focal (
    .i_clk                   ( i_clk            ),
    .i_rst_n                 ( i_rst_n          ),
    .i_initial_time          ( 32'd50_000_000   ),//wait untile the camera is working correctly

    .o_initial_done          ( System_Init_Done   )
);

/*************************************************************************
                Buffer config data
**************************************************************************/
(* mark_debug = "TRUE" *)logic Camera_Config_Ready;
always @(posedge i_clk)
begin
    Camera_Config_Ready<=i_camera_config_ready;
end

logic [1023:0] Camera_Config_Value;

always @(posedge i_clk)
begin
    if(Camera_Config_Ready)//1 clock delay to math the CDC timing
    begin
        Camera_Config_Value<=i_camera_config_value;
    end
    else
    begin
        Camera_Config_Value<=Camera_Config_Value;
    end
end

/*************************************************************************
                Config Focal Length
**************************************************************************/
logic [31:0] Camera_Focal_Length_0;
logic [31:0] Camera_Focal_Length_1;

assign Camera_Focal_Length_0    =Camera_Config_Value[31:0];
assign Camera_Focal_Length_1    =Camera_Config_Value[63:32];

logic           Config_Focal_Length_0_Ready;
logic           Config_Focal_Length_0_Ready_Ack;
logic [15:0]    Config_Focal_Length_0_Value;

logic           Config_Focal_Length_1_Ready;
logic           Config_Focal_Length_1_Ready_Ack;
logic [15:0]    Config_Focal_Length_1_Value;

Update_Camera_Rigister  Update_Camera_Rigister_0 (    //just for focal length
    .i_clk                   ( i_clk                ),
    .i_rst_n                 ( System_Init_Done              ),
    .i_value                 ( Camera_Focal_Length_0         ),


    .o_config_ready          ( Config_Focal_Length_0_Ready       ),
    .i_config_ready_ack      ( Config_Focal_Length_0_Ready_Ack   ),
    .o_config_value          ( Config_Focal_Length_0_Value       )
);

Update_Camera_Rigister  Update_Camera_Rigister_1 (    //just for focal length
    .i_clk                   ( i_clk                ),
    .i_rst_n                 ( System_Init_Done              ),
    .i_value                 ( Camera_Focal_Length_1         ),


    .o_config_ready          ( Config_Focal_Length_1_Ready       ),
    .i_config_ready_ack      ( Config_Focal_Length_1_Ready_Ack   ),
    .o_config_value          ( Config_Focal_Length_1_Value       )
);

/*************************************************************************
                Config Gain
**************************************************************************/
logic [15:0] REG_ANA_Gain_Global;
logic [15:0] REG_DIG_Gain_GR;
logic [15:0] REG_DIG_Gain_R;
logic [15:0] REG_DIG_Gain_B;
logic [15:0] REG_DIG_Gain_GB;
logic [15:0] REG_Fine_Integration_Time;
logic [15:0] REG_Coarse_Integration_Time;

assign REG_ANA_Gain_Global           =Camera_Config_Value[79:64];

assign REG_DIG_Gain_GR               =Camera_Config_Value[111:96];
assign REG_DIG_Gain_R                =Camera_Config_Value[127:112];

assign REG_DIG_Gain_B                =Camera_Config_Value[143:128];
assign REG_DIG_Gain_GB               =Camera_Config_Value[159:144];

assign REG_Fine_Integration_Time     =Camera_Config_Value[175:160];
assign REG_Coarse_Integration_Time   =Camera_Config_Value[191:176];


logic           Camera_Update_Valid;
logic [111:0]   Camera_Need_Update_Value;
logic [111:0]   Camera_Need_Update_Value_Temp;

assign Camera_Need_Update_Value={REG_ANA_Gain_Global,REG_DIG_Gain_GR,REG_DIG_Gain_R,REG_DIG_Gain_B,REG_DIG_Gain_GB,REG_Fine_Integration_Time,REG_Coarse_Integration_Time};


always @(posedge i_clk)
begin
    Camera_Need_Update_Value_Temp<=Camera_Need_Update_Value;
end

always @(posedge i_clk)
begin
    if(Camera_Need_Update_Value_Temp!=Camera_Need_Update_Value)
    begin
        Camera_Update_Valid<=0;
    end
    else
    begin
        Camera_Update_Valid<=1;
    end
end



/*************************************************************************
                update value
**************************************************************************/

Sensor_IMX214  Sensor_IMX214_0 (
    .i_clk                          ( i_clk         ),
    .i_rst_n                        ( i_rst_n&Camera_Update_Valid       ),

    .i_flag                         ( System_Init_Done ),

    .REG_ANA_Gain_Global            ( REG_ANA_Gain_Global   ),
    .REG_DIG_Gain_GR                ( REG_DIG_Gain_GR       ),
    .REG_DIG_Gain_R                 ( REG_DIG_Gain_R        ),
    .REG_DIG_Gain_B                 ( REG_DIG_Gain_B        ),
    .REG_DIG_Gain_GB                ( REG_DIG_Gain_GB       ),
    .REG_Fine_Integration_Time      ( REG_Fine_Integration_Time     ),
    .REG_Coarse_Integration_Time    ( REG_Coarse_Integration_Time   ),

    .i_config_ready                 ( Config_Focal_Length_0_Ready   ),
    .o_config_ready_ack             ( Config_Focal_Length_0_Ready_Ack ),
    .i_config_data                  ( Config_Focal_Length_0_Value    ),

    .o_cmos_scl                     ( o_cmos_scl_0    ),
    .o_cmos_xclk                    (    ),
    .io_cmos_sda                    ( io_cmos_sda_0   )
);

Sensor_IMX214  Sensor_IMX214_1 (
    .i_clk                          ( i_clk         ),
    .i_rst_n                        ( i_rst_n&Camera_Update_Valid       ),

    .i_flag                         ( System_Init_Done ),

    .REG_ANA_Gain_Global            ( REG_ANA_Gain_Global   ),
    .REG_DIG_Gain_GR                ( REG_DIG_Gain_GR       ),
    .REG_DIG_Gain_R                 ( REG_DIG_Gain_R        ),
    .REG_DIG_Gain_B                 ( REG_DIG_Gain_B        ),
    .REG_DIG_Gain_GB                ( REG_DIG_Gain_GB       ),
    .REG_Fine_Integration_Time      ( REG_Fine_Integration_Time     ),
    .REG_Coarse_Integration_Time    ( REG_Coarse_Integration_Time   ),
        
    .i_config_ready                 ( Config_Focal_Length_1_Ready   ),
    .o_config_ready_ack             ( Config_Focal_Length_1_Ready_Ack ),
    .i_config_data                  ( Config_Focal_Length_1_Value    ),

    .o_cmos_scl                     ( o_cmos_scl_1    ),
    .o_cmos_xclk                    (    ),
    .io_cmos_sda                    ( io_cmos_sda_1   )
);

endmodule
