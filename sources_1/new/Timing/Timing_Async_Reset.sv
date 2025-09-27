/************************************************************************************
 Company:             
 Author:             han
 Author Email:       sciencefuture@163.com
 Create Date:        2023-05-22
 Module Name:        
 HDL Type:        Verilog HDL
 Description: 
    
 Additional Comments: 

************************************************************************************/


module Timing_Async_Reset(
    input                 i_clk,
    
    input                 i_in,
    output                o_out
    );



xpm_cdc_async_rst #(
   .DEST_SYNC_FF(2),    // DECIMAL; range: 2-10
   .INIT_SYNC_FF(0),    // DECIMAL; 0=disable simulation init values, 1=enable simulation init values
   .RST_ACTIVE_HIGH(0)  // DECIMAL; 0=active low reset, 1=active high reset
)
xpm_cdc_async_rst_inst (
   .dest_arst(o_out), // 1-bit output: src_arst asynchronous reset signal synchronized to destination
                           // clock domain. This output is registered. NOTE: Signal asserts asynchronously
                           // but deasserts synchronously to dest_clk. Width of the reset signal is at least
                           // (DEST_SYNC_FF*dest_clk) period.

   .dest_clk(i_clk),   // 1-bit input: Destination clock.
   .src_arst(i_in)    // 1-bit input: Source asynchronous reset signal.
);

endmodule
