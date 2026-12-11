// SYNTAX TEST "source-text.sv"

// A bin of a cross selects with binsof, which may be grouped in parentheses
// and joined by logical operators (19.6.1, A.2.11). A group holds a select
// expression, not an expression.

module m;
  covergroup cg @(posedge clk);
    cp: coverpoint v;
    cross cp, w {
      bins s = (binsof(cp) || !binsof(w)) && binsof(cp.t);
//             ^ punctuation.section.group.begin.sv
//              ^^^^^^ keyword.other.binsof.sv - meta.parenthesis.sv
//                     ^^ variable.other.sv - meta.parenthesis.sv
//                                     ^ punctuation.section.group.end.sv
//                                        ^^ keyword.operator.logical.sv
    }
  endgroup
endmodule
