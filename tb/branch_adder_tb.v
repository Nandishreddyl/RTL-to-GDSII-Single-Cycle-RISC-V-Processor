`timescale 1ns/1ps

module branch_adder_tb;

reg [31:0] pc;
reg [31:0] immediate;

wire [31:0] branch_address;

branch_adder uut(

    .pc(pc),
    .immediate(immediate),
    .branch_address(branch_address)

);

initial begin

    pc = 0;
    immediate = 8;
    #10;

    pc = 16;
    immediate = 12;
    #10;

    pc = 40;
    immediate = 20;
    #10;

    $finish;

end

initial begin

    $monitor("Time=%0t PC=%d Immediate=%d BranchAddress=%d",
             $time, pc, immediate, branch_address);

end

initial begin

    $dumpfile("branch_adder.vcd");
    $dumpvars(0,branch_adder_tb);
end

endmodule