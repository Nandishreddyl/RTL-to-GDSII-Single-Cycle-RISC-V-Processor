`timescale 1ns/1ps

module immediate_generator_tb;

reg [31:0] instruction;

wire [31:0] immediate;

immediate_generator uut(

.instruction(instruction),
.immediate(immediate)

);

initial begin

//--------------------------------
// ADDI
//--------------------------------

instruction = 32'h00A08293;

#10;

//-------------------------------
// LW
//-------------------------------

instruction = 32'h0080A303;

#10;

//-------------------------------
// SW
//-------------------------------

instruction = 32'h00512023;

#10;

//-------------------------------
// BEQ
//-------------------------------

instruction = 32'h00208863;

#10;

//-------------------------------
// JAL
//-------------------------------

instruction = 32'h008000EF;

#10;

$finish;

end

initial begin

$monitor(

"Time=%0t Instruction=%h Immediate=%d",

$time,

instruction,

immediate

);

end

initial begin

$dumpfile("immediate_generator.vcd");

$dumpvars(0,immediate_generator_tb);

end

endmodule