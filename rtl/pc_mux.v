module pc_mux(

    input BranchTaken,

    input Jump,

    input [31:0] pc_plus4,

    input [31:0] branch_address,

    input [31:0] jump_address,

    output reg [31:0] next_pc

);

always @(*) begin

    if(Jump)

        next_pc = jump_address;

    else if(BranchTaken)

        next_pc = branch_address;

    else

        next_pc = pc_plus4;

end

endmodule