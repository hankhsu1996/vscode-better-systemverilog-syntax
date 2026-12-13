// SYNTAX TEST "source-text.sv"

// A literal without a size is padded on the left to the width it is assigned to.
module integers_left_padding();
  logic [63:0] word;
  logic [9:0]  addr;
  logic [23:0] color;

  initial begin
    word = 'hx;
//         ^^^ constant.numeric.hex.sv
    addr = 'h z;
//         ^^^^ constant.numeric.hex.sv
    color = 'h 2x4;
//          ^^^^^^ constant.numeric.hex.sv
    word = 'h9;
//         ^^^ constant.numeric.hex.sv
    addr = 'h 3z;
//         ^^^^^ constant.numeric.hex.sv
    color = 'h x6;
//          ^^^^^ constant.numeric.hex.sv
    word = 'hz;
//         ^^^ constant.numeric.hex.sv
  end
endmodule
