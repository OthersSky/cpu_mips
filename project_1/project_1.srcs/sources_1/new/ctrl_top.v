`timescale 1ns / 1ps
module ctrl_top (
    input  wire [5:0] Op,
    input  wire [5:0] funct,
    output wire       PCWr,        // IF 级无条件写 PC
    output wire       PCWrCond,    // IF 级条件写 PC（分支指令）
    output wire       IRWr ,      // IF 级写 IR（取指阶段写入 IF/ID 寄存器）
    output wire       RegDst,
    output wire       RegWrite,
    output wire       ALUsrc,
    output reg  [2:0] ALUOp,
    output wire       Branch,
    output wire       BranchNotEq,
    output wire       Jump,
    output wire       JumpReg,
    output wire       JumpLink,
    output wire       MemWrite,
    output wire       MemtoReg,
    output wire [1:0] ExtOp

);

    wire R_type;
    assign R_type = (Op == 6'b000000);

    // RegDst: 00 -> rt, 01 -> rd, 10 -> 31 (for jal)
    assign RegDst = R_type;  // R型指令写rd，其它默认写rt

    assign RegWrite = R_type
                    || (Op == 6'b100011)   // lw
                    || (Op == 6'b001000)   // addi
                    || (Op == 6'b001101)   // ori
                    || (Op == 6'b001100)   // andi
                    || (Op == 6'b001110)   // xori
                    || (Op == 6'b000011)   // jal
                    || (Op == 6'b001111)   // LUI
                    || (Op == 6'b001010)   // slti
                    || (Op == 6'b001011);  // sltiu
                                      
    assign ALUsrc = (Op == 6'b100011) || (Op == 6'b101011) || // lw/sw
                    (Op == 6'b001000) || (Op == 6'b001101) || // addi/ori
                    (Op == 6'b001010) || (Op == 6'b001011) ||  // sltiu/slti
                    (Op == 6'b001100) || (Op == 6'b001110) || (Op == 6'b001111);//andi/xori/LUI;

    assign MemWrite = (Op == 6'b101011); // sw
    assign MemtoReg = (Op == 6'b100011); // lw

    assign Branch       = (Op == 6'b000100); // beq
    assign BranchNotEq  = (Op == 6'b000101); // bne
    assign Jump         = (Op == 6'b000010)||(Op == 6'b000011); // j
    assign JumpLink     = (Op == 6'b000011); // jal
    assign JumpReg      = R_type && (funct == 6'b001000); // jr
    assign ExtOp = (Op == 6'b001101)  ? 2'b00 :       // ori 零扩展
                   (Op == 6'b001011)  ? 2'b00 :       // sltiu 零扩展
                   (Op == 6'b001100)  ? 2'b00 :       // andi
                   (Op == 6'b001110)  ? 2'b00 :       // xori
                   (Op == 6'b001111)  ? 2'b10 :       // lui - 左移
                                       2'b01;         // 其他 - 符号扩展
    assign PCWr = 1'b1;  
    assign PCWrCond = Branch | BranchNotEq;
    assign IRWr = PCWr;
    // ALUOp：主控信号传给 ALU 控制器
    
    always @(*) begin
        case (Op)
            6'b000000: begin // R-type
                case (funct)
                    6'b100000: ALUOp = 3'b000; // add
                    6'b100001: ALUOp = 3'b000; // addu
                    6'b100010: ALUOp = 3'b001; // sub
                    6'b100011: ALUOp = 3'b001; // sub
                    6'b100100: ALUOp = 3'b010; // and
                    6'b100101: ALUOp = 3'b110; // or
                    6'b100110: ALUOp = 3'b011; // xor
                    6'b100111: ALUOp = 3'b100; // nor
                    6'b101010: ALUOp = 3'b111; // slt
                    6'b101011: ALUOp = 3'b111; // sltu
                    6'b000000: ALUOp = 3'b101; // sll
                    6'b000010: ALUOp = 3'b101; // SRL 
                    6'b000011: ALUOp = 3'b101; // SRA
                    6'b000100: ALUOp = 3'b101; // SLLV
                    6'b000110: ALUOp = 3'b101; // SRLV
                    6'b000111: ALUOp = 3'b101; // SRAV
                    default:   ALUOp = 3'b000;
                endcase
            end
            6'b100011, // lw
            6'b101011, // sw
            6'b001111,//lui
            6'b001000: // addi
                ALUOp = 3'b000;
            6'b001001: // addu
                ALUOp = 3'b000;    
            6'b000100, // beq
            6'b000101: // bne
                ALUOp = 3'b001;
            6'b001101: // ori
                ALUOp = 3'b110;
            6'b000100: // andi
                ALUOp = 3'b010;
            6'b001101: // xori
                ALUOp = 3'b011;   
            6'b001010: // slti
                ALUOp = 3'b111;  // 有符号比较
            6'b001011: // sltiu
                ALUOp = 3'b111;  // 无符号比较
            default:
                ALUOp = 3'b000;
        endcase
    end

endmodule
