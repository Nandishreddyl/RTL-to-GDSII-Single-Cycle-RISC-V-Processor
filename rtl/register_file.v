module register_file(

    input clk,
    input we,

    input [4:0] rs1,
    input [4:0] rs2,
    input [4:0] rd,

    input [31:0] write_data,

    output [31:0] read_data1,
    output [31:0] read_data2

);

    // 32 Registers (x0 - x31)
    reg [31:0] registers [0:31];

    integer i;

    //------------------------------------------
    // Initialize Registers
    //------------------------------------------
    initial begin

        for(i = 0; i < 32; i = i + 1)
            registers[i] = 32'd0;

    end

    //------------------------------------------
    // Read Ports (Combinational)
    //------------------------------------------

    assign read_data1 = (rs1 == 5'd0) ? 32'd0 : registers[rs1];

    assign read_data2 = (rs2 == 5'd0) ? 32'd0 : registers[rs2];

    //------------------------------------------
    // Write Port (Synchronous)
    //------------------------------------------

    always @(posedge clk) begin

        if(we && (rd != 5'd0))
            registers[rd] <= write_data;

    end

endmodule