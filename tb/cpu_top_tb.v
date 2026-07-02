`timescale 1ns/1ps

module cpu_top_tb;

    reg clk;
    reg reset;

    //-------------------------------------
    // Instantiate CPU
    //-------------------------------------

    cpu_top uut(

        .clk(clk),
        .reset(reset)

    );

    //-------------------------------------
    // Clock Generation
    //-------------------------------------

    always #5 clk = ~clk;

    //-------------------------------------
    // Test Sequence
    //-------------------------------------

    initial begin

        clk = 0;
        reset = 1;

        #20;

        reset = 0;

        // Run for sufficient time
        #300;

        $finish;

    end

    //-------------------------------------
    // Waveform Dump
    //-------------------------------------

    initial begin

        $dumpfile("cpu_top.vcd");
        $dumpvars(0,cpu_top_tb);

    end

    //-------------------------------------
    // Monitor Important Signals
    //-------------------------------------

    initial begin

        $display("------------------------------------------------------------");
        $display(" Time\tPC\tInstruction\tALU_Result\tWriteData");
        $display("------------------------------------------------------------");

        $monitor("%0t\t%0d\t%h\t%0d\t\t%0d",

            $time,

            uut.pc_out,
            uut.instruction,
            uut.alu_result,
            uut.write_data

        );

    end

endmodule
