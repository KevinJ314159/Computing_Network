/************************************************************************************
 Company:             
 Author:             han
 Author Email:       sciencefuture@163.com
 Create Date:        2026-06-16
 Module Name:        
 HDL Type:        Verilog HDL
 Description: 

    https://blog.csdn.net/moshanghuakaizfq/article/details/77774356
    
 Additional Comments: 
************************************************************************************/


module Timing_Async_Ready(
    input                    i_clk_in,
    input                    i_clk_out,
    
    input                    i_ready_in,
    
    output                   o_ready_out
    );


`define Use_IP

`ifdef Use_IP

   xpm_cdc_pulse #(
      .DEST_SYNC_FF(4),   // DECIMAL; range: 2-10
      .INIT_SYNC_FF(1),   // DECIMAL; 0=disable simulation init values, 1=enable simulation init values
      .REG_OUTPUT(0),     // DECIMAL; 0=disable registered output, 1=enable registered output
      .RST_USED(0),       // DECIMAL; 0=no reset, 1=implement reset
      .SIM_ASSERT_CHK(0)  // DECIMAL; 0=disable simulation messages, 1=enable simulation messages
   )
   xpm_cdc_pulse_inst (
      .dest_pulse(o_ready_out), // 1-bit output: Outputs a pulse the size of one dest_clk period when a pulse
                               // transfer is correctly initiated on src_pulse input. This output is
                               // combinatorial unless REG_OUTPUT is set to 1.

      .dest_clk(i_clk_out),     // 1-bit input: Destination clock.
      .dest_rst(),     // 1-bit input: optional; required when RST_USED = 1
      .src_clk(i_clk_in),       // 1-bit input: Source clock.
      .src_pulse(i_ready_in),   // 1-bit input: Rising edge of this signal initiates a pulse transfer to the
                               // destination clock domain. The minimum gap between each pulse transfer must be
                               // at the minimum 2*(larger(src_clk period, dest_clk period)). This is measured
                               // between the falling edge of a src_pulse to the rising edge of the next
                               // src_pulse. This minimum gap will guarantee that each rising edge of src_pulse
                               // will generate a pulse the size of one dest_clk period in the destination
                               // clock domain. When RST_USED = 1, pulse transfers will not be guaranteed while
                               // src_rst and/or dest_rst are asserted.

      .src_rst()        // 1-bit input: optional; required when RST_USED = 1
   );

`else

/*************************************************************************
                i_clk_in domain
**************************************************************************/
localparam Pra_Idle         =8'd0;
localparam Pra_Ready        =8'd1;
localparam Pra_Ready_Valid  =8'd2;
localparam Pra_Ready_Done   =8'd3;

logic Ready_In_Done;
logic Ready_Out_Valid;

logic [7:0] State_Ready;

always @(posedge i_clk_in or negedge i_rst_n)
begin
    if (!i_rst_n)
    begin
        State_Ready<=Pra_Idle;
    end 
    else
    begin
        case (State_Ready)
        Pra_Idle:
        begin
            if(i_ready_in)
            begin
                State_Ready<=Pra_Ready;
            end
            else
            begin
                State_Ready<=Pra_Idle;
            end
        end
        Pra_Ready: 
        begin
            State_Ready<=Pra_Ready_Valid;
        end
        Pra_Ready_Valid: 
        begin
            if(Ready_In_Done)
            begin
                State_Ready<=Pra_Ready_Done;
            end
            else
            begin
                State_Ready<=Pra_Ready_Valid;
            end
        end
        Pra_Ready_Done:
        begin
            State_Ready<=Pra_Idle;
        end
        default: 
        begin
            State_Ready<=Pra_Idle;
        end
        endcase
    end
end

(* ASYNC_REG = "true" *) logic [1:0] Ready_In_Done_Temp;
assign Ready_In_Done=Ready_In_Done_Temp[1];

always @(posedge i_clk_in or negedge i_rst_n)
begin
    if (!i_rst_n)
    begin
        Ready_In_Done_Temp<=0;
    end 
    else
    begin
        Ready_In_Done_Temp[0]<=Ready_Out_Valid;
        Ready_In_Done_Temp[1]<=Ready_In_Done_Temp[0];
    end
end
/*************************************************************************
                i_clk_out domain
**************************************************************************/
logic Ready_In_Valid;
assign Ready_In_Valid=State_Ready==Pra_Ready_Valid ? 1'b1 : 1'b0;

(* ASYNC_REG = "true" *) logic [1:0] Ready_Out_Temp;

logic Ready_Out_Rising;
logic Ready_Out_Falling;

assign Ready_Out_Rising=(~Ready_Out_Temp[1])&Ready_Out_Temp[0];
assign Ready_Out_Falling=(~Ready_Out_Temp[0])&Ready_Out_Temp[1];

always @(posedge i_clk_out or negedge i_rst_n)
begin
    if (!i_rst_n)
    begin
        Ready_Out_Temp<=4'd0;
    end 
    else
    begin
        Ready_Out_Temp[0]<=Ready_In_Valid;
        Ready_Out_Temp[1]<=Ready_Out_Temp[0];
    end
end

always @(posedge i_clk_out or negedge i_rst_n)
begin
    if (!i_rst_n)
    begin
        Ready_Out_Valid<=0;
    end 
    else if(Ready_Out_Rising)
    begin
        Ready_Out_Valid<=1;
    end
    else if(Ready_Out_Falling)
    begin
        Ready_Out_Valid<=0;
    end
    else
    begin
        Ready_Out_Valid<=Ready_Out_Valid;
    end
end

assign o_ready_out=Ready_Out_Rising;

`endif 

endmodule
