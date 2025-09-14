`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/04/17 11:08:12
// Design Name: 
// Module Name: EX_MEM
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

module ID_EX(clk,rst,clear,
             Jump_ID, MemtoReg_ID, Beq_ID, MemWr_ID, ALUsrc_ID, 
             RegWr_ID,ALUctr_ID,
             Da_ID,Db_ID,Rw_ID,rs,rt,
             Ext_imm32_ID,Jump_addr_ID,Branch_addr_ID,//id ‰»Î
             Jump_EX, MemtoReg_EX, Beq_EX, MemWr_EX, ALUsrc_EX,
             RegWr_EX,ALUctr_EX,
             Da_EX,Db_EX,Rw_EX,rs_EX,rt_EX,
             Ext_imm32_EX,Jump_addr_EX,Branch_addr_EX ,   //ex ‰≥ˆ
             Shamt_D_ID,Shamt_D_EX,JumpReg_ID,JumpReg_EX,op,op_ex,func,func_ex
    );
    input clk,rst,clear;
    input [29:0] Jump_addr_ID,Branch_addr_ID;
    input Jump_ID, MemtoReg_ID, Beq_ID, MemWr_ID, ALUsrc_ID, RegWr_ID,JumpReg_ID;
    input [2:0]ALUctr_ID;
    input [31:0] Da_ID,Db_ID,Ext_imm32_ID;
    input [4:0] Rw_ID,Shamt_D_ID,rs,rt;
    input [5:0]  op;
    input [5:0]  func;
    output reg [5:0]  op_ex;
    output reg [5:0]  func_ex;
    output reg [29:0] Jump_addr_EX,Branch_addr_EX;
    output reg Jump_EX, MemtoReg_EX, Beq_EX, MemWr_EX,RegWr_EX,ALUsrc_EX,JumpReg_EX;
    output reg [2:0] ALUctr_EX;
    output reg [31:0] Da_EX,Db_EX,Ext_imm32_EX;
    output reg [4:0] Rw_EX,Shamt_D_EX,rs_EX,rt_EX;
   always @(posedge clk or posedge rst)
       begin
          if (rst || clear)
              begin
                  Jump_EX<=0;
                  MemtoReg_EX<=0;
                  Beq_EX<=0;
                  MemWr_EX<=0;
                  ALUsrc_EX<=0;
                  RegWr_EX<=0;
                  ALUctr_EX<=0;
                  Da_EX<=0;
                  Db_EX<=0;
                  Rw_EX<=0;
                  Shamt_D_EX<=0;
                  Ext_imm32_EX<=0;
                  Jump_addr_EX<=0;
                  Branch_addr_EX<=0;
                  JumpReg_EX<=0;
                  op_ex<=0;
                  func_ex<=0;
                  rs_EX<=0;
                  rt_EX<=0;
              end 
           else
              begin
                  Jump_EX<=Jump_ID;
                  MemtoReg_EX<=MemtoReg_ID;
                  Beq_EX<=Beq_ID;
                  MemWr_EX<=MemWr_ID;
                  ALUsrc_EX<=ALUsrc_ID;
                  RegWr_EX<=RegWr_ID;
                  ALUctr_EX<=ALUctr_ID;
                  Da_EX<=Da_ID;
                  Db_EX<=Db_ID;
                  Rw_EX<=Rw_ID;
                  Ext_imm32_EX<=Ext_imm32_ID;
                  Jump_addr_EX<=Jump_addr_ID;
                  Branch_addr_EX<=Branch_addr_ID;  
                  Shamt_D_EX<= Shamt_D_ID;
                  JumpReg_EX<=JumpReg_ID;
                  op_ex<=op;
                  func_ex<=func;
                  rs_EX<=rs;
                  rt_EX<=rt;
                  /*$display("[EX] ALUsrc_EX <= %b, Ext_imm32_EX <= %08X, R2_EX <= %08X", 
                              ALUsrc_ID, Ext_imm32_ID, Db_ID);         */
              end
              
       end   
        
endmodule
