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

  tx_count = 3;
  tx_samples = new[3];
  tx_samples[2] = -40;
  tx_samples[0] = 17;
  tx_samples[1] = 256;
  tx_kind = 8'h5a;

  line_bytes = {<< 8 {tx_count, tx_kind, tx_samples}};
//             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.concatenation.sv
//              ^^ keyword.operator.stream.sv
//                 ^ constant.numeric.integer.sv
//                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.concatenation.sv meta.concatenation.sv

  {<< 8 {rx_count, rx_kind, rx_samples}} = line_bytes;
//^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.concatenation.sv
// ^^ keyword.operator.stream.sv
//    ^ constant.numeric.integer.sv
//      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.concatenation.sv meta.concatenation.sv

  $display("count %0d kind %h", rx_count, rx_kind);
  $display("%0d samples received", rx_samples.size());
end

endmodule
