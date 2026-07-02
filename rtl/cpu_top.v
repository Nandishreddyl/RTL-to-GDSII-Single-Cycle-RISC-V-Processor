module cpu_top(

    

    input clk,
    input reset,

    output [31:0] pc_debug,
    output [31:0] instruction_debug,
    output [3:0] alucontrol_debug,
    output [31:0] result_debug

);
        




    //------------------------------------------
    // Program Counter
    //------------------------------------------

    wire [31:0] pc_out;
    wire [31:0] next_pc;
    wire [31:0] pc_plus4;

    assign pc_plus4 = pc_out + 32'd4;

    //------------------------------------------
    // Instruction Memory
    //------------------------------------------

    wire [31:0] instruction;

    //------------------------------------------
    // Decoder
    //------------------------------------------

    wire [6:0] opcode;
    wire [4:0] rd;
    wire [2:0] funct3;
    wire [4:0] rs1;
    wire [4:0] rs2;
    wire [6:0] funct7;

    //------------------------------------------
    // Immediate Generator
    //------------------------------------------

    wire [31:0] immediate;

    //------------------------------------------
    // Control Unit
    //------------------------------------------

    wire RegWrite;
    wire MemRead;
    wire MemWrite;
    wire Branch;
    wire Jump;
    wire ALUSrc;

    wire [1:0] ResultSrc;
    wire [1:0] ALUOp;

    //------------------------------------------
    // Register File
    //------------------------------------------

    wire [31:0] read_data1;
    wire [31:0] read_data2;

    //------------------------------------------
    // ALU Control
    //------------------------------------------

    wire [3:0] ALUControl;

    //------------------------------------------
    // ALU MUX
    //------------------------------------------

    wire [31:0] alu_input_b;

    //------------------------------------------
    // ALU
    //------------------------------------------

    wire [31:0] alu_result;
    wire zero;

    //------------------------------------------
    // Data Memory
    //------------------------------------------

    wire [31:0] memory_data;

    //------------------------------------------
    // Branch & Jump
    //------------------------------------------

    wire BranchTaken;

    assign BranchTaken = Branch & zero;

    wire [31:0] branch_address;
    wire [31:0] jump_address;

    //------------------------------------------
    // Write Back
    //------------------------------------------

    wire [31:0] write_data;

    //------------------------------------------
    // PC
    //------------------------------------------

    pc pc_inst(

        .clk(clk),
        .reset(reset),

        .next_pc(next_pc),

        .pc_out(pc_out)

    );

    //------------------------------------------
    // Instruction Memory
    //------------------------------------------

    instruction_memory imem_inst(

        .address(pc_out),

        .instruction(instruction)

    );

    //------------------------------------------
    // Decoder
    //------------------------------------------

    instruction_decoder decoder_inst(

        .instruction(instruction),

        .opcode(opcode),

        .rd(rd),

        .funct3(funct3),

        .rs1(rs1),

        .rs2(rs2),

        .funct7(funct7)

    );

    //------------------------------------------
    // Immediate Generator
    //------------------------------------------

    immediate_generator imm_inst(

        .instruction(instruction),

        .immediate(immediate)

    );

    //------------------------------------------
    // Control Unit
    //------------------------------------------

    control_unit cu_inst(

        .opcode(opcode),

        .RegWrite(RegWrite),

        .MemRead(MemRead),

        .MemWrite(MemWrite),

        .Branch(Branch),

        .Jump(Jump),

        .ALUSrc(ALUSrc),

        .ResultSrc(ResultSrc),

        .ALUOp(ALUOp)

    );

    //------------------------------------------
    // Register File
    //------------------------------------------

    register_file rf_inst(

        .clk(clk),

        .we(RegWrite),

        .rs1(rs1),

        .rs2(rs2),

        .rd(rd),

        .write_data(write_data),

        .read_data1(read_data1),

        .read_data2(read_data2)

    );
        //------------------------------------------
    // ALU Control
    //------------------------------------------

    alu_control alu_ctrl(

        .ALUOp(ALUOp),

        .funct3(funct3),

        .funct7(funct7),

        .ALUControl(ALUControl)

    );

    //------------------------------------------
    // ALU Source MUX
    //------------------------------------------

    alu_mux alu_mux_inst(

        .ALUSrc(ALUSrc),

        .register_data(read_data2),

        .immediate(immediate),

        .alu_input(alu_input_b)

    );

    //------------------------------------------
    // ALU
    //------------------------------------------

    alu alu_inst(

        .A(read_data1),

        .B(alu_input_b),

        .ALUControl(ALUControl),

        .Result(alu_result),

        .Zero(zero)

    );

    //------------------------------------------
    // Data Memory
    //------------------------------------------

    data_memory dmem_inst(

        .clk(clk),

        .MemRead(MemRead),

        .MemWrite(MemWrite),

        .address(alu_result),

        .write_data(read_data2),

        .read_data(memory_data)

    );

    //------------------------------------------
    // Branch Adder
    //------------------------------------------

    branch_adder branch_inst(

        .pc(pc_out),

        .immediate(immediate),

        .branch_address(branch_address)

    );

    //------------------------------------------
    // Jump Adder
    //------------------------------------------

    jump_adder jump_inst(

        .pc(pc_out),

        .immediate(immediate),

        .jump_address(jump_address)

    );

    //------------------------------------------
    // PC MUX
    //------------------------------------------

    pc_mux pcmux_inst(

        .BranchTaken(BranchTaken),

        .Jump(Jump),

        .pc_plus4(pc_plus4),

        .branch_address(branch_address),

        .jump_address(jump_address),

        .next_pc(next_pc)

    );

    //------------------------------------------
    // Write Back
    //------------------------------------------

    write_back wb_inst(

        .ResultSrc(ResultSrc),

        .alu_result(alu_result),

        .memory_data(memory_data),

        .pc_plus4(pc_plus4),

        .write_data(write_data)

    );

    assign pc_debug          = pc_out;
assign instruction_debug = instruction;
assign alucontrol_debug  = ALUControl;
assign result_debug      = alu_result;

endmodule
