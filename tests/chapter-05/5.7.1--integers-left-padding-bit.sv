// SYNTAX TEST "source-text.sv"

// A single-bit literal without a base or size fills every bit of the target.
module integers_left_padding_bit();
  logic [31:0] mask;
  logic [5:0]  count;
  logic [7:0]  bus, shadow;

  initial begin
    bus = 'z;
//        ^^ constant.numeric.unbased-unsized.sv
    count = 'x;
//          ^^ constant.numeric.unbased-unsized.sv
    mask = '1;
//         ^^ constant.numeric.unbased-unsized.sv
    shadow = mask[7:0] & '0;
//                     ^ keyword.operator.bitwise.sv
//                       ^^ constant.numeric.unbased-unsized.sv
  end
endmodule
