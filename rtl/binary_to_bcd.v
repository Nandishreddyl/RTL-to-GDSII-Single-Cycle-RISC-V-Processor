module binary_to_bcd(

    input [31:0] binary,

    output reg [3:0] thousands,
    output reg [3:0] hundreds,
    output reg [3:0] tens,
    output reg [3:0] ones

);

integer value;

always @(*)
begin

    value = binary;

    value = value % 10000;

    thousands = value / 1000;
    value = value % 1000;

    hundreds = value / 100;
    value = value % 100;

    tens = value / 10;

    ones = value % 10;

end

endmodule