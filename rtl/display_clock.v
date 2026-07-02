module display_clock(

    input clk,
    input reset,
    output reg refresh_clk

);

reg [15:0] counter;

parameter DIVISOR = 50000;
// 100 MHz / (2 × 50000) ≈ 1 kHz

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        counter <= 0;
        refresh_clk <= 0;
    end
    else
    begin
        if(counter == DIVISOR-1)
        begin
            counter <= 0;
            refresh_clk <= ~refresh_clk;
        end
        else
            counter <= counter + 1;
    end
end

endmodule