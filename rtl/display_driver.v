module display_driver(

    input refresh_clk,
    input reset,

    input [3:0] thousands,
    input [3:0] hundreds,
    input [3:0] tens,
    input [3:0] ones,

    output reg [3:0] an,
    output [6:0] seg,
    output dp

);

reg [1:0] digit_select;
reg [3:0] current_digit;

assign dp = 1'b1;

always @(posedge refresh_clk or posedge reset)
begin

    if(reset)
        digit_select <= 2'b00;
    else
        digit_select <= digit_select + 1;

end

always @(*)
begin

    case(digit_select)

        2'b00:
        begin
            an = 4'b1110;
            current_digit = ones;
        end

        2'b01:
        begin
            an = 4'b1101;
            current_digit = tens;
        end

        2'b10:
        begin
            an = 4'b1011;
            current_digit = hundreds;
        end

        2'b11:
        begin
            an = 4'b0111;
            current_digit = thousands;
        end

        default:
        begin
            an = 4'b1111;
            current_digit = 4'd0;
        end

    endcase

end

seven_segment_decoder decoder(

    .digit(current_digit),
    .seg(seg)

);

endmodule