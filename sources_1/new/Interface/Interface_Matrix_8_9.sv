/************************************************************************************
 Company: 			
 Author: 			han
 Author Email:		sciencefuture@163.com
 Create Date:    	2023-05-04
 Module Name:    	
 HDL Type:        Verilog HDL
 Description: 
	8 row
    9 col
 Additional Comments: 

************************************************************************************/

interface Interface_Matrix_8_9#(Pra_Width = 32)();
    logic[Pra_Width-1:0]              matrix_00;
    logic[Pra_Width-1:0]              matrix_01;
    logic[Pra_Width-1:0]              matrix_02;
    logic[Pra_Width-1:0]              matrix_03;
    logic[Pra_Width-1:0]              matrix_04;
    logic[Pra_Width-1:0]              matrix_05;
    logic[Pra_Width-1:0]              matrix_06;
    logic[Pra_Width-1:0]              matrix_07;
    logic[Pra_Width-1:0]              matrix_08;
    logic[Pra_Width-1:0]              matrix_10;
    logic[Pra_Width-1:0]              matrix_11;
    logic[Pra_Width-1:0]              matrix_12;
    logic[Pra_Width-1:0]              matrix_13;
    logic[Pra_Width-1:0]              matrix_14;
    logic[Pra_Width-1:0]              matrix_15;
    logic[Pra_Width-1:0]              matrix_16;
    logic[Pra_Width-1:0]              matrix_17;
    logic[Pra_Width-1:0]              matrix_18;
    logic[Pra_Width-1:0]              matrix_20;
    logic[Pra_Width-1:0]              matrix_21;
    logic[Pra_Width-1:0]              matrix_22;   
    logic[Pra_Width-1:0]              matrix_23;   
    logic[Pra_Width-1:0]              matrix_24;   
    logic[Pra_Width-1:0]              matrix_25;
    logic[Pra_Width-1:0]              matrix_26;
    logic[Pra_Width-1:0]              matrix_27;
    logic[Pra_Width-1:0]              matrix_28;
    logic[Pra_Width-1:0]              matrix_30;
    logic[Pra_Width-1:0]              matrix_31;
    logic[Pra_Width-1:0]              matrix_32;   
    logic[Pra_Width-1:0]              matrix_33;   
    logic[Pra_Width-1:0]              matrix_34;   
    logic[Pra_Width-1:0]              matrix_35;
    logic[Pra_Width-1:0]              matrix_36;
    logic[Pra_Width-1:0]              matrix_37;
    logic[Pra_Width-1:0]              matrix_38;
    logic[Pra_Width-1:0]              matrix_40;
    logic[Pra_Width-1:0]              matrix_41;
    logic[Pra_Width-1:0]              matrix_42;   
    logic[Pra_Width-1:0]              matrix_43;   
    logic[Pra_Width-1:0]              matrix_44;   
    logic[Pra_Width-1:0]              matrix_45;
    logic[Pra_Width-1:0]              matrix_46;
    logic[Pra_Width-1:0]              matrix_47;
    logic[Pra_Width-1:0]              matrix_48;
    logic[Pra_Width-1:0]              matrix_50;
    logic[Pra_Width-1:0]              matrix_51;
    logic[Pra_Width-1:0]              matrix_52;   
    logic[Pra_Width-1:0]              matrix_53;   
    logic[Pra_Width-1:0]              matrix_54;   
    logic[Pra_Width-1:0]              matrix_55;
    logic[Pra_Width-1:0]              matrix_56;
    logic[Pra_Width-1:0]              matrix_57;
    logic[Pra_Width-1:0]              matrix_58;
    logic[Pra_Width-1:0]              matrix_60;
    logic[Pra_Width-1:0]              matrix_61;
    logic[Pra_Width-1:0]              matrix_62;   
    logic[Pra_Width-1:0]              matrix_63;   
    logic[Pra_Width-1:0]              matrix_64;   
    logic[Pra_Width-1:0]              matrix_65;
    logic[Pra_Width-1:0]              matrix_66;
    logic[Pra_Width-1:0]              matrix_67;
    logic[Pra_Width-1:0]              matrix_68;
    logic[Pra_Width-1:0]              matrix_70;
    logic[Pra_Width-1:0]              matrix_71;
    logic[Pra_Width-1:0]              matrix_72;   
    logic[Pra_Width-1:0]              matrix_73;   
    logic[Pra_Width-1:0]              matrix_74;   
    logic[Pra_Width-1:0]              matrix_75;
    logic[Pra_Width-1:0]              matrix_76;
    logic[Pra_Width-1:0]              matrix_77;
    logic[Pra_Width-1:0]              matrix_78;





modport I_Matrix (input  
                            matrix_00,matrix_01,matrix_02,matrix_03,matrix_04,matrix_05,matrix_06,matrix_07,matrix_08,
                            matrix_10,matrix_11,matrix_12,matrix_13,matrix_14,matrix_15,matrix_16,matrix_17,matrix_18,
                            matrix_20,matrix_21,matrix_22,matrix_23,matrix_24,matrix_25,matrix_26,matrix_27,matrix_28,
                            matrix_30,matrix_31,matrix_32,matrix_33,matrix_34,matrix_35,matrix_36,matrix_37,matrix_38,
                            matrix_40,matrix_41,matrix_42,matrix_43,matrix_44,matrix_45,matrix_46,matrix_47,matrix_48,
                            matrix_50,matrix_51,matrix_52,matrix_53,matrix_54,matrix_55,matrix_56,matrix_57,matrix_58,
                            matrix_60,matrix_61,matrix_62,matrix_63,matrix_64,matrix_65,matrix_66,matrix_67,matrix_68,
                            matrix_70,matrix_71,matrix_72,matrix_73,matrix_74,matrix_75,matrix_76,matrix_77,matrix_78
                            );
modport O_Matrix (output 
                            matrix_00,matrix_01,matrix_02,matrix_03,matrix_04,matrix_05,matrix_06,matrix_07,matrix_08,
                            matrix_10,matrix_11,matrix_12,matrix_13,matrix_14,matrix_15,matrix_16,matrix_17,matrix_18,
                            matrix_20,matrix_21,matrix_22,matrix_23,matrix_24,matrix_25,matrix_26,matrix_27,matrix_28,
                            matrix_30,matrix_31,matrix_32,matrix_33,matrix_34,matrix_35,matrix_36,matrix_37,matrix_38,
                            matrix_40,matrix_41,matrix_42,matrix_43,matrix_44,matrix_45,matrix_46,matrix_47,matrix_48,
                            matrix_50,matrix_51,matrix_52,matrix_53,matrix_54,matrix_55,matrix_56,matrix_57,matrix_58,
                            matrix_60,matrix_61,matrix_62,matrix_63,matrix_64,matrix_65,matrix_66,matrix_67,matrix_68,
                            matrix_70,matrix_71,matrix_72,matrix_73,matrix_74,matrix_75,matrix_76,matrix_77,matrix_78
                            );



endinterface //interfacename


