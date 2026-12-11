// SYNTAX TEST "source-text.sv"

// The left side of a continuous assignment may be an assignment pattern of
// nets (10.3.2, A.8.5), which it drives one by one.

module m;
  assign '{na, nb} = pair;
//       ^^ meta.assignment-pattern-net-lvalue.sv punctuation.section.braces.begin.sv
//         ^^ meta.assignment-pattern-net-lvalue.sv variable.other.sv
  assign #1 '{nc, nd} = pair;
//          ^^ meta.assignment-pattern-net-lvalue.sv punctuation.section.braces.begin.sv
endmodule
