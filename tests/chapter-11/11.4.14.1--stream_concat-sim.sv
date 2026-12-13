// SYNTAX TEST "source-text.sv"

module stream_pack;

shortint tag = {"o", "k"};
int word = {"wx", "yz"};
logic [47:0] framed;

initial begin
  framed = {>> 16 {word, tag}};
//         ^^^^^^^^^^^^^^^^^^^ meta.concatenation.sv
//          ^^ keyword.operator.stream.sv
//             ^^ constant.numeric.integer.sv
//                ^^^^^^^^^^^ meta.concatenation.sv meta.concatenation.sv
  $display("framed = %h, word = %h, tag = %h", framed, word, tag);
end

endmodule
