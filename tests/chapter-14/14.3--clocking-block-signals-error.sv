// SYNTAX TEST "source-text.sv"

// sof and dq are nets here, and always_ff may not assign a net.
module frame_tx_nets(output sof, output dq, input clk, input dd);

  always_ff @(posedge clk) begin
    sof <= !dd;
    dq <= dd;
  end

  clocking mon_cb @(negedge clk);
//^^^^^^^^ storage.type.clocking.sv
//         ^^^^^^ variable.other.sv
//                ^^^^^^^^^^^^^^ meta.clocking-event.sv
//                ^ punctuation.definition.event.sv
//                 ^ punctuation.section.group.begin.sv
//                  ^^^^^^^ keyword.other.negedge.sv
//                          ^^^ variable.other.sv
//                             ^ punctuation.section.group.end.sv
//                              ^ punctuation.terminator.semicolon.sv
    default input #3ps output #1ps;
//  ^^^^^^^ keyword.other.default.sv
//          ^^^^^ storage.modifier.input.sv
//                ^ punctuation.definition.delay.sv
//                 ^ constant.numeric.integer.sv
//                  ^^ constant.numeric.time-unit.sv
//                     ^^^^^^ storage.modifier.output.sv
//                            ^ punctuation.definition.delay.sv
//                             ^ constant.numeric.integer.sv
//                              ^^ constant.numeric.time-unit.sv
//                                ^ punctuation.terminator.semicolon.sv
    output #2ps sof;
//  ^^^^^^ storage.modifier.output.sv
//         ^ punctuation.definition.delay.sv
//          ^ constant.numeric.integer.sv
//           ^^ constant.numeric.time-unit.sv
//              ^^^ variable.other.sv
//                 ^ punctuation.terminator.semicolon.sv
    output dq;
//  ^^^^^^ storage.modifier.output.sv
//         ^^ variable.other.sv
//           ^ punctuation.terminator.semicolon.sv
    input dd;
//  ^^^^^ storage.modifier.input.sv
//        ^^ variable.other.sv
//          ^ punctuation.terminator.semicolon.sv
  endclocking
//^^^^^^^^^^^ storage.type.clocking.sv

endmodule
