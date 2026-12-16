// SYNTAX TEST "source-text.sv"

module stream_swap;

int word = {"wx", "yz"};
int swapped;

initial begin
  swapped = {<< byte {word}};
//          ^^^^^^^^^^^^^^^^ meta.concatenation.sv
//           ^^ keyword.operator.stream.sv
//              ^^^^ storage.type.built-in.sv
//                   ^^^^^^ meta.concatenation.sv meta.concatenation.sv
  $display("bytes of %h swapped: %h", word, swapped);
end

endmodule
