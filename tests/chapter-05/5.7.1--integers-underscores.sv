// SYNTAX TEST "source-text.sv"

module underscored_literals;
  logic [23:0] word;
  logic [11:0] pattern;
  int          period_ps;

  initial begin
    pattern = 12'b1010_0000_1111;
//            ^^^^^^^^^^^^^^^^^^ constant.numeric.binary.sv
    word = 24 'h 7f_0a_31;   // white space around the base
//         ^^ constant.numeric.integer.sv
//            ^^^^^^^^^^^ constant.numeric.hex.sv
    period_ps = 1_000_000;
//              ^^^^^^^^^ constant.numeric.integer.sv
  end

endmodule
