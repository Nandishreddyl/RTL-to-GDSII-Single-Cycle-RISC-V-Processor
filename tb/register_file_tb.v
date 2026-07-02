`timescale 1ns/1ps

module register_file_tb;

reg clk;
reg we;

reg [4:0] rs1;
reg [4:0] rs2;
reg [4:0] rd;

reg [31:0] write_data;

wire [31:0] read_data1;
wire [31:0] read_data2;

register_file uut(

    .clk(clk),
    .we(we),

    .rs1(rs1),
    .rs2(rs2),
    .rd(rd),

    .write_data(write_data),

    .read_data1(read_data1),
    .read_data2(read_data2)

);

always #5 clk = ~clk;

initial begin

    clk = 0;

    //--------------------------------
    // Write x1 = 10
    //--------------------------------

    we = 1;
    rd = 5'd1;
    write_data = 32'd10;

    #10;

    //--------------------------------
    // Write x2 = 20
    //--------------------------------

    rd = 5'd2;
    write_data = 32'd20;

    #10;

    //--------------------------------
    // Read x1 and x2
    //--------------------------------

    we = 0;

    rs1 = 5'd1;
    rs2 = 5'd2;

    #10;

    //--------------------------------
    // Try writing x0
    //--------------------------------

    we = 1;

    rd = 5'd0;
    write_data = 32'd999;

    #10;

    //--------------------------------
    // Read x0
    //--------------------------------

    we = 0;

    rs1 = 5'd0;

    #10;

    $finish;

end

initial begin

    $monitor("Time=%0t we=%b rd=%d write=%d rs1=%d read1=%d rs2=%d read2=%d",
             $time,
             we,
             rd,
             write_data,
             rs1,
             read_data1,
             rs2,
             read_data2);

end

initial begin

    $dumpfile("register_file.vcd");
    $dumpvars(0,register_file_tb);

end

endmodule