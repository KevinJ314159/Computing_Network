/************************************************************************************
 Company:           
 Author:            han
 Author Email:      sciencefuture@163.com
 Create Date:       2022-02-22
 Module Name:       
 HDL Type:        Verilog HDL
 Description: 
    
    
 Additional Comments: 

************************************************************************************/


module Common_Edge_Both(
    input                   i_clk,
    
    input                   i_signal,
    output                  o_rising,
    output                  o_falling
    );


/*************************************************************************
                
**************************************************************************/

logic Buffer;
logic Rising_Edge;
logic Falling_Edge;
assign Rising_Edge=(~Buffer) & i_signal;//rising
assign Falling_Edge=Buffer & (~i_signal);//falling

always_ff @(posedge i_clk)
begin
    Buffer<=i_signal;
end

assign o_rising=Rising_Edge;
assign o_falling=Falling_Edge;

endmodule
