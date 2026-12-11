// SYNTAX TEST "source-text.sv"

// An assignment may wait before it assigns, for a delay, an event, or an event
// repeated a number of times (9.4.5, A.6.5). The control follows "=" or "<=",
// and the expression follows the control. Each may stand on a later line. The
// expression stays in the assignment, and a repeat that starts a statement is
// still a loop.

module m;
  initial begin
    a = repeat (3) @(clk) b;
//    ^ meta.assignments.sv keyword.operator.assignment.sv
//      ^^^^^^ meta.assignments.sv keyword.control.repeat.sv
//                 ^^^^^^ meta.assignments.sv meta.event-control.sv
//                        ^ meta.assignments.sv variable.other.sv
    a <= repeat (n) @(posedge clk) b;
//    ^^ meta.assignments.sv keyword.operator.assignment.sv
//       ^^^^^^ meta.assignments.sv keyword.control.repeat.sv
//                  ^^^^^^^^^^^^^^ meta.assignments.sv meta.event-control.sv
//                                 ^ meta.assignments.sv variable.other.sv
    a <= #3 b;
//       ^ meta.assignments.sv punctuation.definition.delay.sv
//          ^ meta.assignments.sv variable.other.sv
    a <= @(e) b;
//       ^^^^ meta.assignments.sv meta.event-control.sv
//            ^ meta.assignments.sv variable.other.sv
    a =
      repeat
//    ^^^^^^ meta.assignments.sv keyword.control.repeat.sv
      (2) @(e)
//        ^^^^ meta.assignments.sv meta.event-control.sv
      b;
//    ^ meta.assignments.sv variable.other.sv
    a <=
      #3 b;
//    ^ meta.assignments.sv punctuation.definition.delay.sv
//       ^ meta.assignments.sv variable.other.sv
    repeat (2) @(e) a = b;
//  ^^^^^^ meta.loop-statement.sv keyword.control.repeat.sv
  end
//^^^ keyword.control.end.sv - meta.assignments.sv
  task t;
    a = repeat (2) @(e) b;
//      ^^^^^^ meta.assignments.sv keyword.control.repeat.sv
//                      ^ meta.assignments.sv variable.other.sv
  endtask
  initial fork
    a <= repeat (2) @(e) b;
//       ^^^^^^ meta.assignments.sv keyword.control.repeat.sv
//                       ^ meta.assignments.sv variable.other.sv
  join
  always_ff @(posedge clk) q <= repeat (2) @(posedge clk) d;
//                              ^^^^^^ meta.assignments.sv keyword.control.repeat.sv
//                                                        ^ meta.assignments.sv variable.other.sv
endmodule
