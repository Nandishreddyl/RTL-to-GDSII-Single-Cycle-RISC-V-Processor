module alu_control(

    input [1:0] ALUOp,
    input [2:0] funct3,
    input [6:0] funct7,

    output reg [3:0] ALUControl

);

always @(*) begin

    case(ALUOp)

        //------------------------------------------------
        // LW / SW
        //------------------------------------------------

        2'b00:
            ALUControl = 4'b0000;   // ADD

        //------------------------------------------------
        // BEQ
        //------------------------------------------------

        2'b01:
            ALUControl = 4'b0001;   // SUB

        //------------------------------------------------
        // R-Type
        //------------------------------------------------

        2'b10:
        begin

            case({funct7,funct3})

                10'b0000000_000:
                    ALUControl = 4'b0000; // ADD

                10'b0100000_000:
                    ALUControl = 4'b0001; // SUB

                10'b0000000_111:
                    ALUControl = 4'b0010; // AND

                10'b0000000_110:
                    ALUControl = 4'b0011; // OR

                10'b0000000_100:
                    ALUControl = 4'b0100; // XOR

                10'b0000000_010:
                    ALUControl = 4'b0101; // SLT

                10'b0000000_001:
                    ALUControl = 4'b0110; // SLL

                10'b0000000_101:
                    ALUControl = 4'b0111; // SRL

                10'b0100000_101:
                    ALUControl = 4'b1000; // SRA

                default:
                    ALUControl = 4'b0000;

            endcase

        end

        //------------------------------------------------
        // ADDI
        //------------------------------------------------

        2'b11:
            ALUControl = 4'b0000;

        default:
            ALUControl = 4'b0000;

    endcase

end

endmodule