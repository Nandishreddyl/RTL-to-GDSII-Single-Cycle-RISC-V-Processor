`timescale 1ns/1ps

module write_back_tb;

reg [1:0] ResultSrc;

reg [31:0] alu_result;
reg [31:0] memory_data;
reg [31:0] pc_plus4;

wire [31:0] write_data;

write_back uut(

.ResultSrc(ResultSrc),

.alu_result(alu_result),

.memory_data(memory_data),

.pc_plus4(pc_plus4),

.write_data(write_data)

);

initial begin

alu_result = 32'd30;
memory_data = 32'd100;
pc_plus4 = 32'd40;

//----------------------------
// ALU
//----------------------------

ResultSrc = 2'b00;

#10;

//----------------------------
// MEMORY
//----------------------------

ResultSrc = 2'b01;

#10;

//----------------------------
// PC+4
//----------------------------

ResultSrc = 2'b10;

#10;

$finish;

end

initial begin

$monitor(

"Time=%0t ResultSrc=%b WriteData=%d",

$time,

ResultSrc,

write_data

);

end

initial begin

$dumpfile("write_back.vcd");

$dumpvars(0,write_back_tb);

end

endmodule