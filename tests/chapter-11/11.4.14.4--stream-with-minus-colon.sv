// SYNTAX TEST "source-text.sv"

// The range after with in a stream may count down from its base with -:
// (11.4.14.4, A.8.1).

module m;
  initial s = {>>{arr with [2-:3]}};
//                         ^ punctuation.section.brackets.begin.sv
//                           ^^ punctuation.separator.minuscolon.sv
endmodule
