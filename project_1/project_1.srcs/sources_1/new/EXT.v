`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/04/18 22:15:37
// Design Name: 
// Module Name: EXT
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


module EXT (
   input  [15:0] imm16,
   input  [1:0]  ExtOp,
   output reg [31:0] imm32
);

always @(*) begin
   case (ExtOp)
      2'b00: imm32 = {16'd0, imm16};                  // ÁãÀ©Õ¹
      2'b01: imm32 = {{16{imm16[15]}}, imm16};        // ·ûºÅÀ©Õ¹
      2'b10: imm32 = {imm16, 16'd0};                  // ×óÒÆ 16 Î»£¨LUI£©
      default: imm32 = 32'h00000000;
   endcase
end

endmodule
