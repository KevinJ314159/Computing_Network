/************************************************************************************
 Company:             
 Author:             han
 Author Email:       sciencefuture@163.com
 Create Date:        2021-01-19
 Module Name:        
 HDL Type:        Verilog HDL
 Description: 
 
    Note:If the asynchronous reset is one slowest clock wide and the assertion 
    happens very close to the rising edge of slowest clock, 
    then the reset detection may not happen properly causing unexpected behavior. 
    
    To avoid such situations, it is always recommended to have the asynchronous reset 
    asserted for at least 3 or C_SYNCHRONIZER_STAGE (whichever is maximum) slowest clock cycles, 
    though this guide talks about one clock wide reset at some places.Send Feedback
    
    2023-07-05

 Additional Comments: 

************************************************************************************/

module Common_FIFO_Async_Reset(
    input                   i_clk,
    input                   i_ready,
    input                   i_wr_rst_busy,
    input                   i_rd_rst_busy,

    output                  o_reset
    );

parameter Pra_Reset_Time   =8'd8;

/*************************************************************************
                
**************************************************************************/

localparam Pra_Reset_Idle   =8'd0;
localparam Pra_Reset_Ready  =8'd1;
localparam Pra_Reset_Doing  =8'd2;
localparam Pra_Reset_Wait   =8'd3;
localparam Pra_Reset_Check  =8'd4;
localparam Pra_Reset_Error  =8'd5;
localparam Pra_Reset_Done   =8'd6;

localparam Pra_Check_Wait_Time   =8'd64;

logic Reset;

logic [7:0] State_Reset=Pra_Reset_Idle;
logic [7:0] Counter_Reset_Time=0;
assign Reset=State_Reset==Pra_Reset_Doing ? 1'b1 : 1'b0;
assign o_reset=Reset;

always @(posedge i_clk)
begin
    case(State_Reset)
    Pra_Reset_Idle:
    begin
        if(i_ready)
        begin
            State_Reset<=Pra_Reset_Doing;
            Counter_Reset_Time<=8'd0;
        end
        else if(i_wr_rst_busy | i_rd_rst_busy)//TODO here need to prove  not sure but this make image stable
        begin
            State_Reset<=Pra_Reset_Doing;
            Counter_Reset_Time<=8'd0;
        end
        else
        begin
            State_Reset<=Pra_Reset_Idle;
            Counter_Reset_Time<=8'd0;
        end
    end
    Pra_Reset_Ready:
    begin
        State_Reset<=Pra_Reset_Doing;
        Counter_Reset_Time<=8'd0;
    end
    Pra_Reset_Doing:
    begin
        if(Counter_Reset_Time==Pra_Reset_Time)
        begin
            State_Reset<=Pra_Reset_Wait;
            Counter_Reset_Time<=8'd0;
        end
        else
        begin
            State_Reset<=Pra_Reset_Doing;
            Counter_Reset_Time<=Counter_Reset_Time+8'd1;
        end
    end
    Pra_Reset_Wait:
    begin
        if(Counter_Reset_Time==Pra_Check_Wait_Time)
        begin
            State_Reset<=Pra_Reset_Check;
            Counter_Reset_Time<=8'd0;
        end
        else
        begin
            State_Reset<=Pra_Reset_Wait;
            Counter_Reset_Time<=Counter_Reset_Time+8'd1;
        end
    end
    Pra_Reset_Check:
    begin
        if(i_wr_rst_busy | i_rd_rst_busy)
        begin
            State_Reset<=Pra_Reset_Error;
            Counter_Reset_Time<=8'd0;
        end
        else
        begin
            State_Reset<=Pra_Reset_Done;
            Counter_Reset_Time<=8'd0;
        end
    end
    Pra_Reset_Error:
    begin
        if(Counter_Reset_Time==8'd250)
        begin
            State_Reset<=Pra_Reset_Idle;
            Counter_Reset_Time<=8'd0;
        end
        else
        begin
            State_Reset<=Pra_Reset_Error;
            Counter_Reset_Time<=Counter_Reset_Time+8'd1;
        end
    end
    Pra_Reset_Done:
    begin
        State_Reset<=Pra_Reset_Idle;
        Counter_Reset_Time<=8'd0;
    end
    default:
    begin
        State_Reset<=Pra_Reset_Idle;
        Counter_Reset_Time<=8'd0;
    end
    endcase
end
endmodule
