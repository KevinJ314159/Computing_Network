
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
module Common_System_Initial(
    input              i_clk,
    input              i_rst_n,
    
    input    [31:0]    i_initial_time,
    output             o_initial_done
    );

/*************************************************************************
                
**************************************************************************/

logic [31:0] Counter_Initial=0;
logic Initial_Done=0;

always @(posedge i_clk or negedge i_rst_n)
begin
    if (!i_rst_n)
    begin
        Counter_Initial<=32'd0;
        Initial_Done<=1'b0;
    end 
    else if(Counter_Initial==i_initial_time)
    begin
        Counter_Initial<=Counter_Initial;
        Initial_Done<=1'b1;
    end
    else
    begin
        Counter_Initial<=Counter_Initial+1'b1;
        Initial_Done<=1'b0;
    end
end

assign o_initial_done=Initial_Done;

endmodule
