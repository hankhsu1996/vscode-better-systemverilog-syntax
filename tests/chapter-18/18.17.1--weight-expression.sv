// SYNTAX TEST "source-text.sv"

// The weight of a production may be a number or an expression in parentheses
// (18.17.1, A.6.12).

module m;
  initial randsequence (top)
    top : first := (wt + 1) | second := 2;
//                 ^ punctuation.section.group.begin.sv
//                     ^ keyword.operator.arithmetic.sv
//                        ^ punctuation.section.group.end.sv
//                                   ^^ keyword.operator.assignment.sv
    first : { x = 1; };
    second : { x = 2; };
  endsequence
endmodule
