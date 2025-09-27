/************************************************************************************
 Company: 			
 Author: 			han
 Author Email:		sciencefuture@163.com
 Create Date:    	2021-10-120
 Module Name:    	
 HDL Type:        Verilog HDL
 Description: 
	
	
 Additional Comments: 

************************************************************************************/

module SFP_Config_Camera(
    input                  i_clk,

    input [15:0]           i_frame_length,

    output                 o_camera_config_ready,
    output [1023:0]        o_camera_config_value,

    input [31:0]           i_m_axi_rx_tdata,
    input [3:0]            i_m_axi_rx_tkeep,
    input                  i_m_axi_rx_tvalid,
    input                  i_m_axi_rx_tlast
    );

(* mark_debug = "TRUE" *)logic [31:0] Frame_Header;
(* mark_debug = "TRUE" *)logic [31:0] Frame_Checksum;
(* mark_debug = "TRUE" *)logic [31:0] Frame_Counter;
(* mark_debug = "TRUE" *)logic [31:0] Frame_Index;
(* mark_debug = "TRUE" *)logic [15:0] Counter;
(* mark_debug = "TRUE" *)logic [31:0] Frame_Checksum_Temp;
(* mark_debug = "TRUE" *)logic Frame_Check_Valid;
(* mark_debug = "TRUE" *)logic Frame_Header_OK;
(* mark_debug = "TRUE" *)logic Frame_Header_Error;
(* mark_debug = "TRUE" *)logic Frame_Counter_OK;
(* mark_debug = "TRUE" *)logic Frame_Counter_Error;
(* mark_debug = "TRUE" *)logic Frame_Checksum_OK;
(* mark_debug = "TRUE" *)logic Frame_Checksum_Error;



logic [31:0] Camera_0_Focal_Length_Temp=0;
logic [31:0] Camera_1_Focal_Length_Temp=0;

logic [31:0] Camera_0_ANA_Gain_Global_Temp=0;
logic [31:0] Camera_0_DIG_Gain_Temp_0=0;
logic [31:0] Camera_0_DIG_Gain_Temp_1=0;

logic [31:0] Camera_0_Integration_Time_Temp=0;


logic [15:0] Counter_Delay;

always @(posedge i_clk)
begin
    if(i_m_axi_rx_tvalid&i_m_axi_rx_tlast)
    begin
        Counter<=0;
        Frame_Header<=Frame_Header;
        Frame_Index<=Frame_Index;
        Frame_Checksum<=Frame_Checksum;
        Frame_Checksum_Temp<=Frame_Checksum_Temp+i_m_axi_rx_tdata;
        Camera_0_Focal_Length_Temp<=Camera_0_Focal_Length_Temp;
        Camera_1_Focal_Length_Temp<=Camera_1_Focal_Length_Temp;

        Camera_0_ANA_Gain_Global_Temp<=Camera_0_ANA_Gain_Global_Temp;
        Camera_0_DIG_Gain_Temp_0<=Camera_0_DIG_Gain_Temp_0;
        Camera_0_DIG_Gain_Temp_1<=Camera_0_DIG_Gain_Temp_1;
        Camera_0_Integration_Time_Temp<=Camera_0_Integration_Time_Temp;
    end
    else if(i_m_axi_rx_tvalid)
    begin
        Counter<=Counter+1;
        case(Counter)
        16'd0:
        begin
            Frame_Header<=i_m_axi_rx_tdata;
            Frame_Index<=Frame_Index;
            Frame_Checksum<=Frame_Checksum;
            Frame_Checksum_Temp<=0;
        end
        16'd1:
        begin
            Frame_Header<=Frame_Header;
            Frame_Index<=i_m_axi_rx_tdata;
            Frame_Checksum<=Frame_Checksum;
            Frame_Checksum_Temp<=0;
        end
        10'd2:
        begin
            Frame_Header<=Frame_Header;
            Frame_Index<=Frame_Index;
            Frame_Checksum<=i_m_axi_rx_tdata;
            Frame_Checksum_Temp<=0;
        end
        10'd3:
        begin
            Frame_Header<=Frame_Header;
            Frame_Index<=Frame_Index;
            Frame_Checksum<=Frame_Checksum;
            Frame_Checksum_Temp<=0;
        end
        //-------------------need to caculat the checksum------------------------
        10'd4://camera 0 focal length
        begin
            Frame_Header<=Frame_Header;
            Frame_Index<=Frame_Index;
            Frame_Checksum<=Frame_Checksum;
            Frame_Checksum_Temp<=Frame_Checksum_Temp+i_m_axi_rx_tdata;
            Camera_0_Focal_Length_Temp<=i_m_axi_rx_tdata;
            Camera_1_Focal_Length_Temp<=Camera_1_Focal_Length_Temp;
        end
        10'd5://camera 1 focal length
        begin
            Frame_Header<=Frame_Header;
            Frame_Index<=Frame_Index;
            Frame_Checksum<=Frame_Checksum;
            Frame_Checksum_Temp<=Frame_Checksum_Temp+i_m_axi_rx_tdata;
            Camera_1_Focal_Length_Temp<=i_m_axi_rx_tdata;
            Camera_0_Focal_Length_Temp<=Camera_0_Focal_Length_Temp;
        end
        10'd6://ANA_GAIN_GLOBAL
        begin
            Frame_Checksum<=Frame_Checksum;
            Frame_Checksum_Temp<=Frame_Checksum_Temp+i_m_axi_rx_tdata;
            Camera_0_ANA_Gain_Global_Temp<=i_m_axi_rx_tdata;
        end
        10'd7://DIG_GAIN_GR,DIG_GAIN_R
        begin
            Frame_Checksum<=Frame_Checksum;
            Frame_Checksum_Temp<=Frame_Checksum_Temp+i_m_axi_rx_tdata;
            Camera_0_DIG_Gain_Temp_0<=i_m_axi_rx_tdata;
        end
        10'd8://DIG_GAIN_B,DIG_GAIN_GB
        begin
            Frame_Checksum<=Frame_Checksum;
            Frame_Checksum_Temp<=Frame_Checksum_Temp+i_m_axi_rx_tdata;
            Camera_0_DIG_Gain_Temp_1<=i_m_axi_rx_tdata;
        end
        10'd9://Integration_Time
        begin
            Frame_Checksum<=Frame_Checksum;
            Frame_Checksum_Temp<=Frame_Checksum_Temp+i_m_axi_rx_tdata;
            Camera_0_Integration_Time_Temp<=i_m_axi_rx_tdata;
        end


        default:
        begin
            Frame_Header<=Frame_Header;
            Frame_Index<=Frame_Index;
            Frame_Checksum<=Frame_Checksum;
            Frame_Checksum_Temp<=Frame_Checksum_Temp+i_m_axi_rx_tdata;
            Camera_0_Focal_Length_Temp<=Camera_0_Focal_Length_Temp;
            Camera_1_Focal_Length_Temp<=Camera_1_Focal_Length_Temp;

            Camera_0_ANA_Gain_Global_Temp<=Camera_0_ANA_Gain_Global_Temp;
            Camera_0_DIG_Gain_Temp_0<=Camera_0_DIG_Gain_Temp_0;
            Camera_0_DIG_Gain_Temp_1<=Camera_0_DIG_Gain_Temp_1;
            Camera_0_Integration_Time_Temp<=Camera_0_Integration_Time_Temp;
        end
        endcase
    end
    else
    begin
        Counter<=Counter;
        Frame_Header<=Frame_Header;
        Frame_Index<=Frame_Index;
        Frame_Checksum<=Frame_Checksum;
        Camera_0_Focal_Length_Temp<=Camera_0_Focal_Length_Temp;
        Camera_1_Focal_Length_Temp<=Camera_1_Focal_Length_Temp;

        Camera_0_ANA_Gain_Global_Temp<=Camera_0_ANA_Gain_Global_Temp;
        Camera_0_DIG_Gain_Temp_0<=Camera_0_DIG_Gain_Temp_0;
        Camera_0_DIG_Gain_Temp_1<=Camera_0_DIG_Gain_Temp_1;
        Camera_0_Integration_Time_Temp<=Camera_0_Integration_Time_Temp;
    end
end


/*************************************************************************
                check the header and checksum
**************************************************************************/

always @(posedge i_clk)
begin
    Frame_Check_Valid<=i_m_axi_rx_tvalid&i_m_axi_rx_tlast;
    Counter_Delay<=Counter;
end

always @(posedge i_clk)
begin
    if(Frame_Check_Valid)
    begin
        //Header check
        if(Frame_Header[31:8]==24'h68616e)
        begin
            Frame_Header_OK<=1;
        end
        else
        begin
            Frame_Header_Error<=1;
        end
        //Frame Count check
        if(Counter_Delay==i_frame_length-1)
        begin
            Frame_Counter_OK<=1;
        end
        else
        begin
            Frame_Counter_Error<=1;
        end
        //Frame Checksum check
        if(Frame_Checksum_Temp==Frame_Checksum)
        begin
            Frame_Checksum_OK<=1;
        end
        else
        begin
            Frame_Checksum_Error<=1;
        end
    end
    else
    begin

        Frame_Header_OK<=0;
        Frame_Header_Error<=0;
        Frame_Counter_OK<=0;
        Frame_Counter_Error<=0;
        Frame_Checksum_OK<=0;
        Frame_Checksum_Error<=0;

    end
end

(* mark_debug = "TRUE" *)logic Frame_Check_Ok;
(* mark_debug = "TRUE" *)logic Frame_Check_Error;

assign Frame_Check_Ok=Frame_Header_OK&Frame_Counter_OK&Frame_Checksum_OK;
assign Frame_Check_Error=Frame_Header_Error|Frame_Counter_Error|Frame_Checksum_Error;


/*************************************************************************
                lock the value and output
**************************************************************************/
logic           DVP_Bayer_0_VS;


logic [31:0] Camera_0_Focal_Length=0;
logic [31:0] Camera_1_Focal_Length=0;
logic [31:0] Camera_0_ANA_Gain_Global=0;
logic [31:0] Camera_0_DIG_Gain_0=0;
logic [31:0] Camera_0_DIG_Gain_1=0;
logic [31:0] Camera_0_Integration_Time=0;
always @(posedge i_clk)
begin
    if(Frame_Check_Ok)
    begin
        Camera_0_Focal_Length<=Camera_0_Focal_Length_Temp;
        Camera_1_Focal_Length<=Camera_1_Focal_Length_Temp;

        Camera_0_ANA_Gain_Global<=Camera_0_ANA_Gain_Global_Temp;
        Camera_0_DIG_Gain_0<=Camera_0_DIG_Gain_Temp_0;
        Camera_0_DIG_Gain_1<=Camera_0_DIG_Gain_Temp_1;
        Camera_0_Integration_Time<=Camera_0_Integration_Time_Temp;
    end
    else
    begin
        Camera_0_Focal_Length<=Camera_0_Focal_Length;
        Camera_1_Focal_Length<=Camera_1_Focal_Length;

        Camera_0_ANA_Gain_Global<=Camera_0_ANA_Gain_Global;
        Camera_0_DIG_Gain_0<=Camera_0_DIG_Gain_0;
        Camera_0_DIG_Gain_1<=Camera_0_DIG_Gain_1;
        Camera_0_Integration_Time<=Camera_0_Integration_Time;
    end
end


assign o_camera_config_ready=Frame_Check_Ok;


assign o_camera_config_value={
    832'd0,
    Camera_0_Integration_Time,
    Camera_0_DIG_Gain_1,
    Camera_0_DIG_Gain_0,
    Camera_0_ANA_Gain_Global,
    Camera_1_Focal_Length,
    Camera_0_Focal_Length};

endmodule
