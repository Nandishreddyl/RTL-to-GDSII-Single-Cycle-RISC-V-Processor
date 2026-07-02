module control_unit(

    input [6:0] opcode,

    output reg RegWrite,
    output reg MemRead,
    output reg MemWrite,
    output reg Branch,
    output reg Jump,

    output reg ALUSrc,

    // Write Back Source
    // 00 -> ALU Result
    // 01 -> Memory Data
    // 10 -> PC + 4
    output reg [1:0] ResultSrc,

    // ALU Operation
    output reg [1:0] ALUOp

);

always @(*) begin

    //------------------------------------------
    // Default Values
    //------------------------------------------

    RegWrite = 0;
    MemRead  = 0;
    MemWrite = 0;
    Branch   = 0;
    Jump     = 0;

    ALUSrc   = 0;

    ResultSrc = 2'b00;

    ALUOp = 2'b00;

    //------------------------------------------
    // Decode Opcode
    //------------------------------------------

    case(opcode)

    //------------------------------------------
    // R-Type Instructions
    //------------------------------------------

    7'b0110011:
    begin
        RegWrite = 1;
        ALUSrc   = 0;
        ResultSrc = 2'b00;
        ALUOp    = 2'b10;
    end

    //------------------------------------------
    // I-Type (ADDI)
    //------------------------------------------

    7'b0010011:
    begin
        RegWrite = 1;
        ALUSrc   = 1;
        ResultSrc = 2'b00;
        ALUOp    = 2'b11;
    end

    //------------------------------------------
    // Load Word (LW)
    //------------------------------------------

    7'b0000011:
    begin
        RegWrite = 1;
        MemRead  = 1;
        ALUSrc   = 1;
        ResultSrc = 2'b01;
        ALUOp    = 2'b00;
    end

    //------------------------------------------
    // Store Word (SW)
    //------------------------------------------

    7'b0100011:
    begin
        MemWrite = 1;
        ALUSrc   = 1;
        ALUOp    = 2'b00;
    end

    //------------------------------------------
    // Branch Equal (BEQ)
    //------------------------------------------

    7'b1100011:
    begin
        Branch = 1;
        ALUOp  = 2'b01;
    end

    //------------------------------------------
    // Jump and Link (JAL)
    //------------------------------------------

    7'b1101111:
    begin
        RegWrite = 1;
        Jump     = 1;
        ResultSrc = 2'b10;     // Write PC+4
    end

    //------------------------------------------
    // Jump and Link Register (JALR)
    //------------------------------------------

    7'b1100111:
    begin
        RegWrite = 1;
        Jump     = 1;
        ALUSrc   = 1;
        ResultSrc = 2'b10;     // Write PC+4
    end

    //------------------------------------------
    // Default
    //------------------------------------------

    default:
    begin
        RegWrite = 0;
        MemRead  = 0;
        MemWrite = 0;
        Branch   = 0;
        Jump     = 0;

        ALUSrc   = 0;

        ResultSrc = 2'b00;

        ALUOp = 2'b00;
    end

    endcase

end

endmodule