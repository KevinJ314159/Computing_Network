/************************************************************************************
 Company:           
 Author:            han
 Author Email:      sciencefuture@163.com
 Create Date:       2023-06-08
 Module Name:       
 HDL Type:        Verilog HDL
 Description: 
    
    
    2022-06-28
    delete o_axi_tx_en

    2020-06-30
    hardware debug fix 

    2023-06-08
    update to Computing_Network_V3
    
 Revision:V1.0
    
 Additional Comments: 

************************************************************************************/

module Common_AXI_TX(
    input                   i_clk,
    
    input                   i_axi_tx_start,    
    input  [31:0]           i_axi_tx_length,
    output                  o_axi_tx_start_ack,
        
    input                   i_axi_tx_tready,
    output                  o_axi_tx_tvalid,
    output                  o_axi_tx_tlast,
    output  [15:0]          o_axi_tx_counter
    );

/*************************************************************************
                   
**************************************************************************/

localparam Pra_AXI_TX_Idle    =8'd0;
localparam Pra_AXI_TX_Doing   =8'd1;
localparam Pra_AXI_TX_Done    =8'd2;

logic [31:0]    Counter=0;
logic [7:0]     State_AXI_TX=Pra_AXI_TX_Idle;
logic           AXI_TX_En;
logic  [31:0]   AXI_TX_Length=0;


assign AXI_TX_En=State_AXI_TX==Pra_AXI_TX_Doing ? 1 : 0;



assign         o_axi_tx_tvalid=(AXI_TX_En==1) & i_axi_tx_tready;
assign         o_axi_tx_tlast=(AXI_TX_En==1 && Counter==AXI_TX_Length-1) & i_axi_tx_tready;
assign         o_axi_tx_start_ack=State_AXI_TX==Pra_AXI_TX_Done ? 1 : 0;
assign         o_axi_tx_counter=Counter;



always @(posedge i_clk)
begin
    case(State_AXI_TX)
    Pra_AXI_TX_Idle:
    begin
        if(i_axi_tx_start)
        begin
            Counter<=0;
            AXI_TX_Length<=i_axi_tx_length;
            State_AXI_TX<=Pra_AXI_TX_Doing;
        end
        else
        begin
            Counter<=0;
            AXI_TX_Length<=0;
            State_AXI_TX<=Pra_AXI_TX_Idle;
        end
    end
    Pra_AXI_TX_Doing:
    begin
        if(i_axi_tx_tready)
        begin
            if(Counter==AXI_TX_Length-1)
            begin
                Counter<=0;
                AXI_TX_Length<=AXI_TX_Length;
                State_AXI_TX<=Pra_AXI_TX_Done;
            end
            else
            begin
                Counter<=Counter+1;
                AXI_TX_Length<=AXI_TX_Length;
                State_AXI_TX<=Pra_AXI_TX_Doing;
            end
        end
        else
        begin
            Counter<=Counter;
            AXI_TX_Length<=AXI_TX_Length;
            State_AXI_TX<=Pra_AXI_TX_Doing;
        end
    end
    Pra_AXI_TX_Done:
    begin
        Counter<=0;
        AXI_TX_Length<=AXI_TX_Length;
        State_AXI_TX<=Pra_AXI_TX_Idle;
    end
    default:
    begin
        Counter<=0;
        AXI_TX_Length<=0;
        State_AXI_TX<=Pra_AXI_TX_Idle;
    end
    endcase
end


endmodule
