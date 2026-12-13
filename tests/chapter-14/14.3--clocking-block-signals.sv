// SYNTAX TEST "source-text.sv"

module frame_tx(output logic sof, output logic dq, input clk, input dd);

  always_ff @(posedge clk) begin
    sof <= !dd;
    dq <= dd;
  end

clocking mon_cb @(negedge clk);
//<-------- storage.type.clocking.sv
//       ^^^^^^ variable.other.sv
  default input #3ps output #1ps;
//^^^^^^^ keyword.other.default.sv
//        ^^^^^ storage.modifier.input.sv
//              ^ punctuation.definition.delay.sv
//               ^ constant.numeric.integer.sv
//                ^^ constant.numeric.time-unit.sv
//                   ^^^^^^ storage.modifier.output.sv
//                           ^ constant.numeric.integer.sv
  output #2ps sof;
//^^^^^^ storage.modifier.output.sv
//       ^ punctuation.definition.delay.sv
//            ^^^ variable.other.sv
  output dq;
//^^^^^^ storage.modifier.output.sv
  input dd;
//^^^^^ storage.modifier.input.sv
//      ^^ variable.other.sv
endclocking
//<----------- storage.type.clocking.sv

endmodule
