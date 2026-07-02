module instruction_memory(

    input [31:0] address,

    output [31:0] instruction

);

reg [31:0] memory [0:255];

integer i;

initial begin

    // Initialize all memory locations with NOP
    for(i=0;i<256;i=i+1)
        memory[i] = 32'h00000013;      // ADDI x0,x0,0

    //--------------------------------------------------
    // Program Starts
    //--------------------------------------------------

    // x1 = 10
    memory[0] = 32'h00A00093;     // ADDI x1,x0,10

    // x2 = 20
    memory[1] = 32'h01400113;     // ADDI x2,x0,20

    // x3 = x1 + x2
    memory[2] = 32'h002081B3;     // ADD x3,x1,x2

    // x4 = x2 - x1
    memory[3] = 32'h40110233;     // SUB x4,x2,x1

    // MEM[0] = x3
    memory[4] = 32'h00302023;     // SW x3,0(x0)

    // x5 = MEM[0]
    memory[5] = 32'h00002283;     // LW x5,0(x0)

    // if(x3==x5)
    memory[6] = 32'h00518463;     // BEQ x3,x5,+8

    // skipped if branch is taken
    memory[7] = 32'h00100313;     // ADDI x6,x0,1

    // branch destination
    memory[8] = 32'h00200393;     // ADDI x7,x0,2

    // JAL x0,+8
    memory[9] = 32'h0080006F;

    // skipped because of jump
    memory[10] = 32'h00300413;    // ADDI x8,x0,3

    // Jump destination
    memory[11] = 32'h00400493;    // ADDI x9,x0,4

end

assign instruction = memory[address[31:2]];

endmodule