/************************************************************************************
 Company:             
 Author:             han
 Author Email:       sciencefuture@163.com
 Create Date:        2021-02-01
 Module Name:        
 HDL Type:        Verilog HDL
 Description: 
    
 Additional Comments: 

************************************************************************************/

interface Interface_Kernel();

    logic[7:0]              kernel_00;
    logic[7:0]              kernel_01;
    logic[7:0]              kernel_02;
    logic[7:0]              kernel_03;
    logic[7:0]              kernel_04;
    logic[7:0]              kernel_10;
    logic[7:0]              kernel_11;
    logic[7:0]              kernel_12;
    logic[7:0]              kernel_13;
    logic[7:0]              kernel_14;
    logic[7:0]              kernel_20;
    logic[7:0]              kernel_21;
    logic[7:0]              kernel_22;   
    logic[7:0]              kernel_23;   
    logic[7:0]              kernel_24;   
    logic[7:0]              kernel_30;
    logic[7:0]              kernel_31;
    logic[7:0]              kernel_32;   
    logic[7:0]              kernel_33;   
    logic[7:0]              kernel_34;   
    logic[7:0]              kernel_40;
    logic[7:0]              kernel_41;
    logic[7:0]              kernel_42;   
    logic[7:0]              kernel_43;   
    logic[7:0]              kernel_44;   

modport I_Kernel_33 (input  kernel_00,kernel_01,kernel_02,
                            kernel_10,kernel_11,kernel_12,
                            kernel_20,kernel_21,kernel_22);

modport O_Kernel_33 (output kernel_00,kernel_01,kernel_02,
                            kernel_10,kernel_11,kernel_12,
                            kernel_20,kernel_21,kernel_22);


modport I_Kernel_55 (input  kernel_00,kernel_01,kernel_02,kernel_03,kernel_04,
                            kernel_10,kernel_11,kernel_12,kernel_13,kernel_14,
                            kernel_20,kernel_21,kernel_22,kernel_23,kernel_24,
                            kernel_30,kernel_31,kernel_32,kernel_33,kernel_34,
                            kernel_40,kernel_41,kernel_42,kernel_43,kernel_44
                            );

modport O_Kernel_55 (output kernel_00,kernel_01,kernel_02,kernel_03,kernel_04,
                            kernel_10,kernel_11,kernel_12,kernel_13,kernel_14,
                            kernel_20,kernel_21,kernel_22,kernel_23,kernel_24,
                            kernel_30,kernel_31,kernel_32,kernel_33,kernel_34,
                            kernel_40,kernel_41,kernel_42,kernel_43,kernel_44
                            );

endinterface //interfacename


