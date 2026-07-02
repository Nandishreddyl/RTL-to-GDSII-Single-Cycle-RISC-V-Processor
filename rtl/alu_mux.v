module alu_mux(

    input ALUSrc,

    input [31:0] register_data,

    input [31:0] immediate,

    output [31:0] alu_input

);

assign alu_input =
        (ALUSrc) ?
        immediate :
        register_data;

endmodule