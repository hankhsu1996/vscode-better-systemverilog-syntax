// SYNTAX TEST "source-text.sv"

module sized_literals;
  wire  [23:0] bus = 24'hz;   // every bit floats
//                   ^^^^^ constant.numeric.hex.sv
  bit    [5:0] opcode;
  reg    [9:0] addr;
  byte unsigned count;
  logic  [6:0] flags;

  initial begin
    opcode = 6'b100110;
//           ^^^^^^^^^ constant.numeric.binary.sv
    addr = 10'hx;             // every bit unknown
//         ^^^^^ constant.numeric.hex.sv
    count = 8'D200;           // an upper-case base letter
//          ^^^^^^ constant.numeric.decimal.sv
    flags = 7'b1x00101;       // one bit unknown
//          ^^^^^^^^^^ constant.numeric.binary.sv
  end

endmodule
