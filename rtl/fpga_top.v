module fpga_top(

    input clk,
    input btnC,

    output [15:0] led,

    output [3:0] an,
    output [6:0] seg,
    output dp

);

    //------------------------------------------
    // Slow CPU Clock (1 Hz)
    //------------------------------------------

    wire slow_clk;

    clock_divider clk_div(

        .clk(clk),
        .reset(btnC),
        .slow_clk(slow_clk)

    );

    //------------------------------------------
    // CPU
    //------------------------------------------

    wire [31:0] pc_debug;
    wire [31:0] instruction_debug;
    wire [3:0] alucontrol_debug;
    wire [31:0] result_debug;

    cpu_top cpu(

        .clk(slow_clk),
        .reset(btnC),

        .pc_debug(pc_debug),
        .instruction_debug(instruction_debug),
        .alucontrol_debug(alucontrol_debug),
        .result_debug(result_debug)

    );

    //------------------------------------------
    // LEDs
    //------------------------------------------

    assign led[3:0]  = alucontrol_debug;
    assign led[15:4] = instruction_debug[11:0];

    //------------------------------------------
    // Display Clock (≈1 kHz)
    //------------------------------------------

    wire refresh_clk;

    display_clock disp_clk(

        .clk(clk),
        .reset(btnC),
        .refresh_clk(refresh_clk)

    );

    //------------------------------------------
    // Binary to BCD
    //------------------------------------------

    wire [3:0] thousands;
    wire [3:0] hundreds;
    wire [3:0] tens;
    wire [3:0] ones;

    binary_to_bcd bcd(

        .binary(result_debug),

        .thousands(thousands),
        .hundreds(hundreds),
        .tens(tens),
        .ones(ones)

    );

    //------------------------------------------
    // Seven Segment Display
    //------------------------------------------

    display_driver display(

        .refresh_clk(refresh_clk),
        .reset(btnC),

        .thousands(thousands),
        .hundreds(hundreds),
        .tens(tens),
        .ones(ones),

        .an(an),
        .seg(seg),
        .dp(dp)

    );

endmodule