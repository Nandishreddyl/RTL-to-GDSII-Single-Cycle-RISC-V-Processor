`timescale 1ns/1ps

module alu_tb;

reg [31:0] A;
reg [31:0] B;

reg [2:0] ALUControl;

wire [31:0] Result;
wire Zero;

alu uut(

    .A(A),
    .B(B),
    .ALUControl(ALUControl),

    .Result(Result),
    .Zero(Zero)

);

initial
begin

// ADD
A=10; B=20; ALUControl=4'b0000; #10;

// SUB
A=30; B=10; ALUControl=4'b0001; #10;

// AND
A=12; B=10; ALUControl=4'b0010; #10;

// OR
A=12; B=10; ALUControl=4'b0011; #10;

// XOR
A=12; B=10; ALUControl=4'b0100; #10;

// SLT
A=5; B=8; ALUControl=4'b0101; #10;

// SLL
A=5; B=2; ALUControl=4'b0110; #10;

// SRL
A=32; B=2; ALUControl=4'b0111; #10;

// SRA
A=-16; B=2; ALUControl=4'b1000; #10;
    #10;

    $finish;

end

initial
begin

    $monitor(
        "Time=%0t A=%d B=%d ALUCtrl=%b Result=%d Zero=%b",
        $time,
        A,
        B,
        ALUControl,
        Result,
        Zero
    );

end

initial
begin

    $dumpfile("alu.vcd");
    $dumpvars(0, alu_tb);

end

endmodule