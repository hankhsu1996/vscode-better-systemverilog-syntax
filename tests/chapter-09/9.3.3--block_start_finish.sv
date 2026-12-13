// SYNTAX TEST "source-text.sv"

module fork_finish;
  logic req, ack;
  logic [7:0] data;

  initial begin
    fork
//  ^^^^ keyword.control.fork.sv
      #30 req = 1'b1;
//    ^ punctuation.definition.delay.sv
//     ^^ constant.numeric.integer.sv
      #5  data = 8'h3c;
      begin
//    ^^^^^ keyword.control.begin.sv
        #12 ack = 1'b0;
        #40 ack = 1'b1;
      end
//    ^^^ keyword.control.end.sv
    join
//  ^^^^ keyword.control.join.sv
    // The block above finishes with its slowest branch, at time 52
    fork
//  ^^^^ keyword.control.fork.sv
      #8 req = 1'b0;
      #8 data = 'h00;
//    ^ punctuation.definition.delay.sv
//       ^^^^ variable.other.sv
//              ^^^^ constant.numeric.hex.sv
    join
//  ^^^^ keyword.control.join.sv
  end
endmodule
