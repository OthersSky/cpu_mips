`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/04/17 11:05:54
// Design Name: 
// Module Name: IF_ID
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


module IF_ID(clk,rst,clear,PC31_28_IF,im_dout_IF,PCplus1_IF,
             PC31_28_ID,PCplus1_ID,im_dout_ID,IRWr,stall);
   input clk,rst,clear,IRWr,stall;
   input [3:0] PC31_28_IF;
   input [29:0] PCplus1_IF;
   input [31:0] im_dout_IF;
   output reg [29:0] PCplus1_ID;
   output reg[31:0] im_dout_ID;
   output reg[3:0] PC31_28_ID;
   always @(posedge clk or posedge rst)
      begin
         if (rst||clear)
             begin
                  PC31_28_ID<=0;
                  PCplus1_ID<=0;
                  im_dout_ID<=0;
             end 
        else        
         if (IRWr)
             begin
                  PC31_28_ID<=PC31_28_IF;
                  PCplus1_ID<=PCplus1_IF;
                  im_dout_ID<=im_dout_IF;
             end
         else
             begin
                 PC31_28_ID<=PC31_28_ID;
                 PCplus1_ID<=PCplus1_ID;
                 im_dout_ID<=im_dout_ID;
             end
      end
endmodule

