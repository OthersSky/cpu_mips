`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/05/11 13:01:34
// Design Name: 
// Module Name: relationcheck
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


module relationcheck(Rw_EX,Rw_MEM,RegWr_EX,RegWr_MEM,rs,rt,stall);
   input [4:0] Rw_EX,Rw_MEM;
   input RegWr_EX,RegWr_MEM;
   input [4:0]  rs,rt;
   output stall;  
   wire s1,s2,s3,s4,s5,s6;
   assign s1=(Rw_EX==0)?0:1;
   assign s2=(Rw_MEM==0)?0:1;
   assign s3=(rs==Rw_EX)?1:0;
   assign s4=(rs==Rw_MEM)?1:0;
   assign s5=(rt==Rw_EX)?1:0;
   assign s6=(rt==Rw_MEM)?1:0;
   assign stall=(s1 & s3 & RegWr_EX )|(s2 & s4 & RegWr_MEM )
                |(s1 & s5 & RegWr_EX )|(s2 & s6 & RegWr_MEM );
endmodule
