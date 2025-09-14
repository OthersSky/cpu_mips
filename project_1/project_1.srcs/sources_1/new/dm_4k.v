`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/04/18 22:14:51
// Design Name: 
// Module Name: dm_4k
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


module dm_4k( Addr, Din, MemWr, clk, Dout );
   input  [9:0] Addr;
   input  [31:0] Din;
   input         MemWr;
   input         clk;
   output [31:0] Dout;  
   reg [7:0] dmem[4095:0]; 
   //wire [9:0] Addr;
   //assign Addr=addr32[9:0];
   assign Dout = {
           dmem[{Addr[9:2], 2'b00}    ], // ¸ßÎ»×Ö½Ú [31:24]
           dmem[{Addr[9:2], 2'b01}    ], // [23:16]
           dmem[{Addr[9:2], 2'b10}    ], // [15:8]
           dmem[{Addr[9:2], 2'b11}    ]  // [7:0]
       };
       
   always @(posedge clk) begin
      if (MemWr)begin
         dmem[{Addr[9:2], 2'b00}] <= Din[31:24];
         dmem[{Addr[9:2], 2'b01}] <= Din[23:16];
         dmem[{Addr[9:2], 2'b10}] <= Din[15:8];
         dmem[{Addr[9:2], 2'b11}] <= Din[7:0];
         //$display("dmem[0--3]=%2X,%2X,%2X,%2X",  dmem[0], dmem[1], dmem[2],dmem[3]);
         //$display("dmem[4--7]=%2X,%2X,%2X,%2X",  dmem[4], dmem[5], dmem[6],dmem[7]);
         //$display("dmem[16-19]= %2X %2X %2X %2X", dmem[16], dmem[17], dmem[18], dmem[19]);
         end
   end // end always
   //assign Dout = {dmem[Addr],dmem[Addr+1],dmem[Addr+2],dmem[Addr+3]};  
endmodule               
