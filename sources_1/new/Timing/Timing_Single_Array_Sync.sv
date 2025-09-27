/************************************************************************************
 Company: 			
 Author: 			han
 Author Email:		sciencefuture@163.com
 Create Date:    	2022-01-01
 Module Name:    	
 HDL Type:        Verilog HDL
 Description: 

    https://blog.csdn.net/moshanghuakaizfq/article/details/77774356

    https://zhuanlan.zhihu.com/p/147058600
    
 Additional Comments: 
************************************************************************************/


module Timing_Single_Array_Sync#(parameter WIDTH=4)(
	input					         i_clk,
	
	input		[WIDTH-1:0]    	i_in,
	output	[WIDTH-1:0]	    	o_out
	);


   xpm_cdc_array_single #(
      .DEST_SYNC_FF(4),   // DECIMAL; range: 2-10
      .INIT_SYNC_FF(0),   // DECIMAL; 0=disable simulation init values, 1=enable simulation init values
      .SIM_ASSERT_CHK(0), // DECIMAL; 0=disable simulation messages, 1=enable simulation messages
      .SRC_INPUT_REG(0),  // DECIMAL; 0=do not register input, 1=register input
      .WIDTH(WIDTH)           // DECIMAL; range: 1-1024
   )
   xpm_cdc_array_single_inst (
      .dest_out(o_out), // WIDTH-bit output: src_in synchronized to the destination clock domain. This
                           // output is registered.

      .dest_clk(i_clk), // 1-bit input: Clock signal for the destination clock domain.
      .src_clk(),   // 1-bit input: optional; required when SRC_INPUT_REG = 1
      .src_in(i_in)      // WIDTH-bit input: Input single-bit array to be synchronized to destination clock
                           // domain. It is assumed that each bit of the array is unrelated to the others. This
                           // is reflected in the constraints applied to this macro. To transfer a binary value
                           // losslessly across the two clock domains, use the XPM_CDC_GRAY macro instead.
   );


endmodule


