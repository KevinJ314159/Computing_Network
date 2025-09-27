/************************************************************************************
 Company:             
 Author:             han
 Author Email:       sciencefuture@163.com
 Create Date:        2023-07-05
 Module Name:        
 HDL Type:        Verilog HDL
 Description: 
    add header to the DVP user data and then send data by sfp 

 Additional Comments: 

************************************************************************************/

module Interface_Convert_DVP_SFP_Buffer(
    input                           i_image_clk,
    Interface_Image.I_Image         i_image,

    input              i_buffer_clk,
    output             o_buffer_ready,
    input              i_buffer_ready_done_ack,//when it's done, valid this signal

    input              i_buffer_read_en,
    output[31:0]       o_buffer_read_data
    );

parameter Pra_Version                   =32'd0;
parameter Pra_Build_ID                  =32'd0;
parameter Pra_Package_Information       =32'd0;

localparam Pra_Read_Burst_Length        =1020;//locked won't change
localparam Pra_Package_Type_NULL        =8'h00;
localparam Pra_Package_Type_SOF         =8'h01;
localparam Pra_Package_Type_MOF         =8'h02;
localparam Pra_Package_Type_EOF         =8'h03;


/*************************************************************************
                assign value
**************************************************************************/

logic       DVP_VS;
logic       DVP_HS;
logic [7:0] DVP_Data;

assign DVP_VS=i_image.image_vs;
assign DVP_HS=i_image.image_hs;
assign DVP_Data=i_image.image_data;

/*************************************************************************
                VS HS CDC and Edge check 
**************************************************************************/
logic CDC_DVP_VS;
logic CDC_DVP_HS;

Timing_Single_Sync  u_Timing_Single_Sync_VS (
    .i_clk                   ( i_buffer_clk   ),
    .i_in                    ( DVP_VS       ),
    .o_out                   ( CDC_DVP_VS     )
);
Timing_Single_Sync  u_Timing_Single_Sync_HS (
    .i_clk                   ( i_buffer_clk   ),
    .i_in                    ( DVP_HS       ),
    .o_out                   ( CDC_DVP_HS     )
);

(* ASYNC_REG = "true" *)logic [1:0] VS;
(* ASYNC_REG = "true" *)logic [1:0] HS;

always @(posedge i_buffer_clk)
begin
    VS[0]<=CDC_DVP_VS;
    VS[1]<=VS[0];
    HS[0]<=CDC_DVP_HS;
    HS[1]<=HS[0];
end

logic VS_Start;
logic VS_End;
logic HS_Start;
logic HS_End;
assign VS_Start=VS[0] & (~VS[1]);//rising edge
assign VS_End=VS[1] & (~VS[0]);//falling edge
assign HS_Start=HS[0] & (~HS[1]);//rising edge
assign HS_End=HS[1] & (~HS[0]);//falling edge
/*************************************************************************
                
**************************************************************************/

logic [7:0] State_FIFO_Ready;

localparam Pra_FIFO_Ready_Idle                =8'd0;
localparam Pra_FIFO_Ready_SOF_Check           =8'd1;
localparam Pra_FIFO_Ready_SOF                 =8'd2;
localparam Pra_FIFO_Ready_SOF_Wait_Ack        =8'd3;
localparam Pra_FIFO_Ready_MOF_Check           =8'd4;
localparam Pra_FIFO_Ready_MOF                 =8'd5;
localparam Pra_FIFO_Ready_MOF_Wait_Ack        =8'd6;
localparam Pra_FIFO_Ready_EOF                 =8'd7;
localparam Pra_FIFO_Ready_EOF_Wait_Ack        =8'd8;
localparam Pra_FIFO_Ready_All_Done            =8'd9;

logic [10:0] FIFO_Data_Count;

logic Frame_End;
logic [7:0] State_VS_Ready;
localparam Pra_VS_Idle             =8'd0;
localparam Pra_VS_Check            =8'd1;
localparam Pra_VS_Check_FIFO       =8'd3;
localparam Pra_VS_Ready            =8'd4;
assign Frame_End=State_VS_Ready==Pra_VS_Ready ? 1'b1 : 1'b0;

always @(posedge i_buffer_clk)
begin
    case (State_VS_Ready)
    Pra_VS_Idle: 
    begin
        State_VS_Ready<=Pra_VS_Check;
    end
    Pra_VS_Check: 
    begin
        if(VS_End)
        begin
            State_VS_Ready<=Pra_VS_Check_FIFO;
        end
        else
        begin
            State_VS_Ready<=Pra_VS_Check;
        end
    end
    Pra_VS_Check_FIFO: 
    begin
        if(State_FIFO_Ready==Pra_FIFO_Ready_MOF_Check)
        begin
            State_VS_Ready<=Pra_VS_Ready;
        end
        else
        begin
            State_VS_Ready<=Pra_VS_Check_FIFO;
        end
    end
    Pra_VS_Ready: 
    begin
        State_VS_Ready<=Pra_VS_Idle;
    end
    default: 
    begin
        State_VS_Ready<=Pra_VS_Idle;
    end
    endcase
end


always @(posedge i_buffer_clk)
begin
    case (State_FIFO_Ready)
    Pra_FIFO_Ready_Idle:
    begin
        if(VS_Start)
        begin
            State_FIFO_Ready<=Pra_FIFO_Ready_SOF_Check;
        end
        else
        begin
            State_FIFO_Ready<=Pra_FIFO_Ready_Idle;
        end
    end
    Pra_FIFO_Ready_SOF_Check:
    begin
        if(FIFO_Data_Count>=Pra_Read_Burst_Length)
        begin
            State_FIFO_Ready<=Pra_FIFO_Ready_SOF;
        end
        else
        begin
            State_FIFO_Ready<=Pra_FIFO_Ready_SOF_Check;
        end
    end
    Pra_FIFO_Ready_SOF:
    begin
        State_FIFO_Ready<=Pra_FIFO_Ready_SOF_Wait_Ack;
    end
    Pra_FIFO_Ready_SOF_Wait_Ack:
    begin
        if(i_buffer_ready_done_ack)
        begin
            State_FIFO_Ready<=Pra_FIFO_Ready_MOF_Check;
        end
        else
        begin
            State_FIFO_Ready<=Pra_FIFO_Ready_SOF_Wait_Ack;
        end
    end
    Pra_FIFO_Ready_MOF_Check:
    begin
        if(FIFO_Data_Count>=Pra_Read_Burst_Length)
        begin
            State_FIFO_Ready<=Pra_FIFO_Ready_MOF;
        end
        else if(Frame_End)
        begin
            State_FIFO_Ready<=Pra_FIFO_Ready_EOF;
        end
        else
        begin
            State_FIFO_Ready<=Pra_FIFO_Ready_MOF_Check;
        end
    end
    Pra_FIFO_Ready_MOF:
    begin
        State_FIFO_Ready<=Pra_FIFO_Ready_MOF_Wait_Ack;
    end
    Pra_FIFO_Ready_MOF_Wait_Ack:
    begin
        if(i_buffer_ready_done_ack)
        begin
            State_FIFO_Ready<=Pra_FIFO_Ready_MOF_Check;
        end
        else
        begin
            State_FIFO_Ready<=Pra_FIFO_Ready_MOF_Wait_Ack;
        end
    end
    Pra_FIFO_Ready_EOF:
    begin
        State_FIFO_Ready<=Pra_FIFO_Ready_EOF_Wait_Ack;
    end
    Pra_FIFO_Ready_EOF_Wait_Ack:
    begin
        if(i_buffer_ready_done_ack)
        begin
            State_FIFO_Ready<=Pra_FIFO_Ready_All_Done;
        end
        else
        begin
            State_FIFO_Ready<=Pra_FIFO_Ready_EOF_Wait_Ack;
        end
    end
    Pra_FIFO_Ready_All_Done:
    begin
        State_FIFO_Ready<=Pra_FIFO_Ready_Idle;
    end
    default: 
    begin
        State_FIFO_Ready<=Pra_FIFO_Ready_Idle;
    end
    endcase
end

logic FIFO_Ready=0;
logic [7:0] Ready_Type=0;
assign o_buffer_ready=FIFO_Ready;

always @(posedge i_buffer_clk)
begin
    if (i_buffer_ready_done_ack)
    begin
        FIFO_Ready<=1'd0;
        Ready_Type<=Pra_Package_Type_NULL;
    end 
    else
    begin
        case (State_FIFO_Ready)
        Pra_FIFO_Ready_Idle: 
        begin
            FIFO_Ready<=1'd0;
            Ready_Type<=Pra_Package_Type_NULL;
        end
        Pra_FIFO_Ready_SOF_Wait_Ack:
        begin
            FIFO_Ready<=1'd1;
            Ready_Type<=Pra_Package_Type_SOF;
        end
        Pra_FIFO_Ready_MOF_Wait_Ack:
        begin
            FIFO_Ready<=1'd1;
            Ready_Type<=Pra_Package_Type_MOF;
        end
        Pra_FIFO_Ready_EOF_Wait_Ack:
        begin
            FIFO_Ready<=1'd1;
            Ready_Type<=Pra_Package_Type_EOF;
        end
        default: 
        begin
            FIFO_Ready<=1'd0;
            Ready_Type<=Pra_Package_Type_NULL;
        end
        endcase
    end
end


/*************************************************************************
                   FIFO
**************************************************************************/
logic FIFO_Full;
logic FIFO_Empty;
logic FIFO_WR_Busy;
logic FIFO_RD_Busy;

logic FIFO_Reset;
logic FIFO_Reset_Temp;

assign FIFO_Reset_Temp=State_FIFO_Ready==Pra_FIFO_Ready_All_Done ? 1'b1 : 1'b0;

Common_FIFO_Async_Reset u_Common_FIFO_Async_Reset (
    .i_clk                   ( i_buffer_clk           ),
    .i_ready                 ( FIFO_Reset_Temp         ),
    .i_wr_rst_busy           ( FIFO_WR_Busy   ),
    .i_rd_rst_busy           ( FIFO_RD_Busy   ),
    .o_reset                 ( FIFO_Reset         )
);

logic FIFO_Read_En;
logic [31:0] FIFO_Read_Data;


FIFO_8_32_8192 FIFO_8_32_8192 (
    .rst(FIFO_Reset),                      // input wire rst

    .wr_clk(i_image_clk),                // input wire wr_clk
    .din(DVP_Data),                      // input wire [7 : 0] din
    .wr_en(DVP_HS),                  // input wire wr_en

    .rd_clk(i_buffer_clk),                // input wire rd_clk
    .rd_en(FIFO_Read_En),                  // input wire rd_en
    .dout(FIFO_Read_Data),                    // output wire [31 : 0] dout

    .full(FIFO_Full),                    // output wire full
    .empty(FIFO_Empty),                  // output wire empty
    .rd_data_count(FIFO_Data_Count),  // output wire [10 : 0] rd_data_count
    .wr_data_count(),  // output wire [12 : 0] wr_data_count
    .wr_rst_busy(FIFO_WR_Busy),      // output wire wr_rst_busy
    .rd_rst_busy(FIFO_RD_Busy)      // output wire rd_rst_busy
    );



/*************************************************************************
                   Add Header to the Package
**************************************************************************/
logic [15:0] Frame_Index=0;

always @(posedge i_buffer_clk)
begin
    if(VS_Start)
    begin
        Frame_Index<=Frame_Index+1;
    end
    else
    begin
      Frame_Index<=Frame_Index;
    end
end

logic [15:0] Counter_Buffer_En=0;

always @(posedge i_buffer_clk)
begin
    if(i_buffer_read_en)
    begin
        if(Counter_Buffer_En>1 && Counter_Buffer_En<Pra_Read_Burst_Length+2)//window the fifo data and add header before the fifo data
        begin
            FIFO_Read_En<=1;
        end
        else
        begin
            FIFO_Read_En<=0;
        end
        Counter_Buffer_En<=Counter_Buffer_En+1;
    end
    else
    begin
        Counter_Buffer_En<=0;
        FIFO_Read_En<=0;
    end
end

logic [31:0] Buffer_Read_Data=0;
assign o_buffer_read_data=Buffer_Read_Data;

always @(posedge i_buffer_clk)
begin
    if(Counter_Buffer_En==0 && i_buffer_read_en==1'b1)
    begin
        Buffer_Read_Data<=Pra_Version;
    end
    else if(Counter_Buffer_En==1 && i_buffer_read_en==1'b1)
    begin
        Buffer_Read_Data<=Pra_Build_ID;
    end
    else if(Counter_Buffer_En==2 && i_buffer_read_en==1'b1)
    begin
        Buffer_Read_Data<={16'd0,Frame_Index};
    end
    else if(Counter_Buffer_En==3 && i_buffer_read_en==1'b1)
    begin
        Buffer_Read_Data<={Pra_Package_Information[31:8],Ready_Type};
    end
    else
    begin
        Buffer_Read_Data<=FIFO_Read_Data;
    end
end


endmodule
