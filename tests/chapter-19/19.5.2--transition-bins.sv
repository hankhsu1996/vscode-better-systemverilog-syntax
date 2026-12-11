// SYNTAX TEST "source-text.sv"

// A bin of transitions lists sequences of values joined by =>, each value
// possibly repeated (19.5.2, A.2.11).

module m;
  covergroup cg @(posedge clk);
    coverpoint v {
      bins t = (1 => 2 => [3:4]), (5 [*2] => 6 [-> 1] => 7 [= 2]);
//             ^ punctuation.section.group.begin.sv
//                ^^ keyword.operator.trans-set.sv
//                                   ^ punctuation.section.brackets.begin.sv
//                                    ^ keyword.operator.trans-range.sv
//                                              ^^ keyword.operator.trans-range.sv
//                                                          ^ keyword.operator.trans-range.sv
//                                                               ^ punctuation.terminator.semicolon.sv
    }
  endgroup
endmodule
