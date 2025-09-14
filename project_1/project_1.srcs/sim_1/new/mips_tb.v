`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/04/19 10:02:59
// Design Name: 
// Module Name: mips_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module mips_tb();
   reg clk, rst;
   mips U_MIPS(
      .clk(clk), .rst(rst)
   );
   initial begin
      $readmemh( "nop.hex" , U_MIPS.U_IM.imem) ;
      $monitor("PCWR = 0x%8X", U_MIPS.U_CTRL.PCWr); 
      $monitor("PC = 0x%8X, IM = 0x%8X,IM_id = 0x%8X", U_MIPS.U_PC.PC, U_MIPS.U_IM.Dout,U_MIPS.U_IF_ID.im_dout_ID ); 
     // $monitor("PC+1 = 0x%8X, Branch_addr_EX = 0x%8X,Branch= 0x%8X", U_MIPS.U_Branch.d0, U_MIPS.U_Branch.d1,U_MIPS.U_Branch.s ); 
      $monitor("result = 0x%8X,result-wb = 0x%8X,MUX2_ALUsrc.y = 0x%8X,MUX2_Dw = 0x%8X,result-mem = 0x%8X,npc = 0x%8X,beanch= 0x%8X", U_MIPS.U_ALU.result,U_MIPS.U_MUX2_MemtoReg.d0,U_MIPS.U_MUX2_ALUsrc.y,U_MIPS.U_MUX2_JAL.y,U_MIPS.U_EX_MEM.result_MEM,U_MIPS.U_JR.y,U_MIPS.U_Branch.s); 
      $monitor("alu-a = 0x%8X, alu-b = 0x%8X,ALUctr = 0x%8X,result = 0x%8X,Db = 0x%8X", U_MIPS.U_ALU.A, U_MIPS.U_MUX2_ALUsrc.s,U_MIPS.U_ALU.ALUctr,U_MIPS.U_ALU.result , U_MIPS.U_RF.Db); 
      $monitor("Da_EX = 0x%8X, Db_EX = 0x%8X,Ext_imm32_EX = 0x%8X", U_MIPS.U_ID_EX.Da_EX, U_MIPS.U_ID_EX.Db_EX,U_MIPS.U_ID_EX.Ext_imm32_EX ); 
     // $monitor("IMM16 = 0x%8X, extop = 0x%8X,Ext_imm32_ID = 0x%8X", U_MIPS.U_EXT.imm16, U_MIPS.U_EXT.ExtOp,U_MIPS.U_EXT.imm32 ); 
      //$monitor("IF_ID.im_dout_ID= 0x%8X", U_MIPS.U_IF_ID.im_dout_ID ); 
     // $monitor("ID_EX.R1_EX = 0x%8X£¬ID_EX.R2_EX = 0x%8X", U_MIPS.U_ID_EX.Da_EX,U_MIPS.U_ID_EX.Db_EX); 
     // $monitor("U_MIPS.EX_MEM.result_MEM = 0x%8X", U_MIPS.U_EX_MEM.result_MEM); 
      $monitor("result_write = 0x%8X", U_MIPS.U_MEM_WB.result_WB); 
     // $monitor("Db = 0x%8X,OF = 0x%8X,is_add = 0x%8X,is_sub = 0x%8X,is_addi = 0x%8X,OF_add = 0x%8X", U_MIPS.U_RF.Db,U_MIPS.U_ALU.OF,U_MIPS.U_ALU.is_add,U_MIPS.U_ALU.is_sub,U_MIPS.U_ALU.is_addi,U_MIPS.U_ALU.OF_add); 
      $monitor("MEM_WB.dm_dout_WB = 0x%8X", U_MIPS.U_MEM_WB.dm_dout_WB); 
      clk = 1 ;
      rst = 1 ;
      #10 ;
      rst = 0 ;
   end
   always
	   #(20) clk = ~clk;  
endmodule

