`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/04/18 22:11:41
// Design Name: 
// Module Name: PC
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


module PC( clk, rst,PCen,  NPC, PC );          
   input         clk;
   input         rst;
   input         PCen;
   input  [29:0] NPC;
   output [29:0] PC;
   
   reg [29:0] PC;            
   always @(posedge clk ) begin
      if ( rst ) 
         PC <= 30'h0000_0000;   
      else 
         if (PCen)
            PC <= NPC;
         else
            PC <= PC; //stall=1时PC保持不变
   end // end always         
endmodule
