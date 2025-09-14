`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/04/18 22:13:24
// Design Name: 
// Module Name: alu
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


module alu (A, B, op,Shamt, funct,ALUctr, result, Zero,OF);          
   input  [31:0] A, B;
   input  [4:0]  Shamt;
   input  [5:0]  funct,op;
   input  [2:0]  ALUctr;
   output reg [31:0] result;
   output  Zero; 
   output  OF;     
   always @(*) begin
      case (ALUctr)
          3'b000: result = A + B;   //add=000
          3'b001: result = A - B;  //sub =001
          3'b010: result = A & B;//and  =010
          3'b011: result = A ^ B;//xor  =011
          3'b100: result = ~ (A | B);//nor  =100
          
          3'b110: result = A | B;//or  =110
          3'b111: result = (flag_slt) ? 1 : 0;
          3'b101: begin  // SHIFT о╣ап
                          case (funct)
                              6'b000000: result = B << Shamt;                        // SLL
                              6'b000010: result = B >> Shamt;                        // SRL
                              6'b000011: result = $signed(B) >>> Shamt;              // SRA
                              6'b000100: result = B << A[4:0];         // SLLV: rt << rs[4:0]
                              6'b000110: result = B >> A[4:0];         // SRLV: rt >> rs[4:0]
                              6'b000111: result = $signed(B) >>> A[4:0];// SRAV
                              default:    result = 32'd0;
                          endcase
                      end
          default:result = A + B+1;
      endcase
   end // end always;
   assign Zero = (A - B == 0) ? 1 : 0;
   
   wire cmp_signed = ($signed(A) < $signed(B));
   wire cmp_unsigned = (A < B);
   wire flag_slt = ((funct == 6'b101010)||(op==6'b001010)) ? cmp_signed
                  : ((funct == 6'b101011)||(op==6'b001011)) ? cmp_unsigned
                  : 1'b0;
                  
  wire is_add   = (funct == 6'b100000);
   wire is_sub   = (funct == 6'b100010);
   wire is_addi  = (op    == 6'b001000);
                  
   wire OF_add  = ( A[31] &  B[31] & ~result[31])
                               | (~A[31] & ~B[31] &  result[31]);
   wire OF_sub  = ( A[31] & ~B[31] & ~result[31])
                               | (~A[31] &  B[31] &  result[31]);
                  
  assign OF = (is_add  | is_addi) ? OF_add :(is_sub) ? OF_sub : 1'b0;
 
endmodule    

