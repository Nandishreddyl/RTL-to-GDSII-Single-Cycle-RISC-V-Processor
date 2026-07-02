module jump_adder(

    input [31:0] pc,

    input [31:0] immediate,

    output [31:0] jump_address

);

assign jump_address = pc + immediate;

endmodule