`timescale 1ns/1ps

module data_memory_tb;

reg clk;

reg MemRead;
reg MemWrite;

reg [31:0] address;
reg [31:0] write_data;

wire [31:0] read_data;

data_memory uut(

    .clk(clk),

    .MemRead(MemRead),
    .MemWrite(MemWrite),

    .address(address),

    .write_data(write_data),

    .read_data(read_data)

);

always #5 clk = ~clk;

initial begin

    clk = 0;

    //---------------------------------
    // Store 30 at Address 0
    //---------------------------------

    MemWrite = 1;
    MemRead = 0;

    address = 32'd0;

    write_data = 32'd30;

    #10;

    //---------------------------------
    // Read Address 0
    //---------------------------------

    MemWrite = 0;
    MemRead = 1;

    address = 32'd0;

    #10;

    //---------------------------------
    // Store 100 at Address 16
    //---------------------------------

    MemWrite = 1;
    MemRead = 0;

    address = 32'd16;

    write_data = 32'd100;

    #10;

    //---------------------------------
    // Read Address 16
    //---------------------------------

    MemWrite = 0;
    MemRead = 1;

    address = 32'd16;

    #10;

    $finish;

end

initial begin

$monitor(

"Time=%0t MemWrite=%b MemRead=%b Address=%d Write=%d Read=%d",

$time,

MemWrite,

MemRead,

address,

write_data,

read_data

);

end

initial begin

$dumpfile("data_memory.vcd");

$dumpvars(0,data_memory_tb);

end

endmodule