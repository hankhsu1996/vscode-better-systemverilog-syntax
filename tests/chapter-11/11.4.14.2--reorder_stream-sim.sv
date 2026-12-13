// SYNTAX TEST "source-text.sv"

module stream_flip;

int word = {"wx", "yz"};
int flipped;

initial begin
  flipped = {<< 4 {word}};
//          ^^^^^^^^^^^^^ meta.concatenation.sv
//           ^^ keyword.operator.stream.sv
//              ^ constant.numeric.integer.sv
//                ^^^^^^ meta.concatenation.sv meta.concatenation.sv
  $display("nibbles of %h reversed: %h", word, flipped);
end

endmodule
