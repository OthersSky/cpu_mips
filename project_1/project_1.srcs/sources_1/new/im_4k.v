`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/04/18 22:12:26
// Design Name: 
// Module Name: im_4k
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


module im_4k( addr, Dout );
    
    input [29:0] addr;
    output [31:0] Dout;
    reg [31:0] imem[4095:0];
    wire [11:0]addr00;
    assign addr00=addr[11:0];
    assign Dout = imem[addr00];  
endmodule 
