// SYNTAX TEST "source-text.sv"

// A nonblocking trigger may wait for an event that repeats a number of times
// (15.5.1, A.6.5).

module m;
  initial ->> repeat (2) @(posedge clk) ev;
//            ^^^^^^ keyword.control.repeat.sv
//                   ^ punctuation.section.group.begin.sv
//                       ^ punctuation.definition.event.sv
//                                      ^^ variable.other.sv
endmodule
