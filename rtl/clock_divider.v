module clock_divider(

    input clk,
    input reset,
    output reg slow_clk

);

reg [31:0] counter;

parameter DIVISOR = 50_000_000;
// 100 MHz / (2 × 50,000,000) = 1 Hz

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        counter <= 0;
        slow_clk <= 0;
    end
    else
    begin
        if(counter == DIVISOR-1)
        begin
            counter <= 0;
            slow_clk <= ~slow_clk;
        end
        else
            counter <= counter + 1;
    end
end

endmodule