`timescale 1ns/1ps

module pc_mux_tb;

reg Branch;

reg [31:0] pc_plus4;
reg [31:0] branch_address;

wire [31:0] next_pc;

pc_mux uut(

    .Branch(Branch),

    .pc_plus4(pc_plus4),

    .branch_address(branch_address),

    .next_pc(next_pc)

);

initial begin

    Branch = 0;

    pc_plus4 = 8;
    branch_address = 100;

    #10;

    Branch = 1;

    #10;

    $finish;

end

initial begin

    $monitor("Time=%0t Branch=%b NextPC=%d",
             $time,
             Branch,
             next_pc);

end

initial begin

    $dumpfile("pc_mux.vcd");
    $dumpvars(0,pc_mux_tb);
end

endmodule