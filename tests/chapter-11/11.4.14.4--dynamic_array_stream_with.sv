// SYNTAX TEST "source-text.sv"

module sample_frames;

shortint tx_count;
byte tx_kind;
int tx_samples[];

shortint rx_count;
byte rx_kind;
int rx_samples[];

initial begin
  bit [7:0] line_bytes[$];

  tx_samples = new[3];
  tx_kind = 8'h5a;
  tx_count = 3;

  line_bytes = {<< 8 {tx_count, tx_samples, tx_kind}};
//             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.concatenation.sv
//              ^^ keyword.operator.stream.sv
//                 ^ constant.numeric.integer.sv
//                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.concatenation.sv meta.concatenation.sv

  {<< 8 {rx_count, rx_samples with [0 +: rx_count], rx_kind}} = line_bytes;
//^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.concatenation.sv
// ^^ keyword.operator.stream.sv
//    ^ constant.numeric.integer.sv
//      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.concatenation.sv meta.concatenation.sv
//       ^^^^^^^^ variable.other.sv
//                 ^^^^^^^^^^ variable.other.sv
//                            ^^^^ keyword.other.with.sv
//                                  ^ constant.numeric.integer.sv
//                                    ^^ punctuation.separator.pluscolon.sv
//                                       ^^^^^^^^ variable.other.sv
//                                                  ^^^^^^^ variable.other.sv
//                                                            ^ keyword.operator.assignment.sv
//                                                              ^^^^^^^^^^ variable.other.sv
end

endmodule
