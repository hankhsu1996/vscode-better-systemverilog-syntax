// SYNTAX TEST "source-text.sv"

// The braces after a coverpoint's expression and its iff hold the bins
// (19.5, A.2.11), while braces that start the expression are a
// concatenation. A label before the next coverpoint is a name and one colon,
// so the "::" of a scope or the ":" of a condition does not end a coverpoint
// early. A value range in a bins list or after inside is a value, a
// range or a value with a tolerance (11.4.13, 19.5.1), and the bracket that
// starts it is never a select.

module m;
  covergroup cg;
    coverpoint a iff (en) {
//                        ^ meta.bins-or-empty.sv punctuation.section.braces.begin.sv
      bins one = {1};
//    ^^^^ meta.bins-or-empty.sv meta.bins.sv storage.type.bins.sv
    }
    coverpoint {a, b} {
//             ^ meta.concatenation.sv punctuation.section.braces.begin.sv
//                  ^ meta.concatenation.sv punctuation.section.braces.end.sv
//                    ^ meta.bins-or-empty.sv punctuation.section.braces.begin.sv
      bins two = {2};
    }
//  ^ meta.cover-point.sv meta.bins-or-empty.sv punctuation.section.braces.end.sv
    coverpoint a
//  ^^^^^^^^^^ storage.type.coverpoint.sv
    {
//  ^ meta.bins-or-empty.sv punctuation.section.braces.begin.sv
      bins three = {3};
    }
    coverpoint a {
      bins r = {[0:3], [8:$], [16 +/- 2], [32 +%- 10]};
//              ^ punctuation.section.brackets.begin.sv - meta.dimension.sv
//                        ^ constant.numeric.dollar.sv
//                                ^^^ keyword.operator.tolerance.sv
//                                            ^^^ keyword.operator.tolerance.sv
    }
    coverpoint pkg::v { bins s = {4}; }
//                    ^ meta.bins-or-empty.sv punctuation.section.braces.begin.sv
//                                    ^ meta.cover-point.sv meta.bins-or-empty.sv punctuation.section.braces.end.sv
    coverpoint c ? a : b { bins t = {5}; }
//                       ^ meta.bins-or-empty.sv punctuation.section.braces.begin.sv
//                                       ^ meta.cover-point.sv meta.bins-or-empty.sv punctuation.section.braces.end.sv
    coverpoint d;
//  ^^^^^^^^^^ meta.covergroup-declaration-body.sv storage.type.coverpoint.sv
  endgroup
//^^^^^^^^ storage.type.covergroup.sv
  initial if (x inside {[0:3], [8 +/- 1]}) y = 1;
//                      ^ punctuation.section.brackets.begin.sv - meta.dimension.sv
//                                ^^^ keyword.operator.tolerance.sv
//                                         ^ variable.other.sv
endmodule
