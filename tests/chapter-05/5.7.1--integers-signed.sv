// SYNTAX TEST "source-text.sv"

module signed_literals;
  logic signed [11:0] offset;
  bit [5:0] trim;
  reg [4:0] delta;
  int probe;

  initial begin
    trim = 6'sh3f;        // all ones, read as minus one
//         ^^^^^^ constant.numeric.hex.sv
    offset = -12'd 300;   // white space between the base and the digits
//           ^ keyword.operator.arithmetic.sv
//            ^^^^^^^^ constant.numeric.decimal.sv
    probe = 10'sd?;       // a lone question mark fills every bit with z
//          ^^^^^^ constant.numeric.decimal.sv
    delta = -5'sd9;
//          ^ keyword.operator.arithmetic.sv
//           ^^^^^ constant.numeric.decimal.sv
  end

endmodule
