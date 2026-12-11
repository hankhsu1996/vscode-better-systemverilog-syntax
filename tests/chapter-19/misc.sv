// SYNTAX TEST "source-text.sv"

// A covergroup header whose parenthesis or brace starts on a later line keeps
// it, and ends where it closes
module covergroup_paren_on_next_line;
  covergroup cg with function sample
//              ^^^^ keyword.other.with.sv
    (int v);
//  ^ punctuation.section.group.begin.sv
//        ^ punctuation.section.group.end.sv
    cp : coverpoint v iff
//                    ^^^ keyword.control.iff.sv
      (en);
//    ^ punctuation.section.group.begin.sv
//       ^ punctuation.section.group.end.sv
    cq : coverpoint v {
//       ^^^^^^^^^^ storage.type.coverpoint.sv
      bins low = {[0:3]} with
//                       ^^^^ keyword.other.with.sv
        (item > 1);
//      ^ punctuation.section.group.begin.sv
//               ^ punctuation.section.group.end.sv
      bins high = {[4:7]} iff
//                        ^^^ keyword.control.iff.sv
        (en);
//      ^ punctuation.section.group.begin.sv
    }
//  ^ punctuation.section.braces.end.sv
    cr : cross cp, cq iff
//                    ^^^ keyword.control.iff.sv
      (en) {
//    ^ punctuation.section.group.begin.sv
//       ^ punctuation.section.group.end.sv
      bins b1 = binsof
//              ^^^^^^ keyword.other.binsof.sv
        (cp) intersect
//      ^ punctuation.section.group.begin.sv
//         ^ punctuation.section.group.end.sv
//           ^^^^^^^^^ keyword.other.intersect.sv
        {[0:1]} iff
//      ^ punctuation.section.braces.begin.sv
//            ^ punctuation.section.braces.end.sv
//              ^^^ keyword.control.iff.sv
        (en);
//      ^ punctuation.section.group.begin.sv
      bins b2 = binsof(cq) with
//                         ^^^^ keyword.other.with.sv
        (cq > 1);
//      ^ punctuation.section.group.begin.sv
    }
//  ^ punctuation.section.braces.end.sv
    cs : coverpoint v;
//       ^^^^^^^^^^ storage.type.coverpoint.sv
  endgroup

  covergroup cg2 @@
//               ^^ punctuation.definition.block-event.sv
    (begin f);
//  ^ punctuation.section.group.begin.sv
//          ^ punctuation.section.group.end.sv
    cp : coverpoint v;
//       ^^^^^^^^^^ storage.type.coverpoint.sv
  endgroup

  // A block event names the start or the end of a method, so its `begin` and
  // `end` are keywords inside the parenthesis and do not close it
  covergroup cg3 @@(begin f or end g);
//                 ^ punctuation.section.group.begin.sv
//                  ^^^^^ keyword.control.begin.sv
//                          ^^ keyword.other.or.sv
//                             ^^^ keyword.control.end.sv
//                                  ^ punctuation.section.group.end.sv
    cp : coverpoint v;
//       ^^^^^^^^^^ storage.type.coverpoint.sv
  endgroup
endmodule

// The set of a bins is any covergroup expression, such as a function call or
// an operator
module bins_set_expression;
  covergroup cg;
    coverpoint w {
      bins b = pick_set(4);
//             ^^^^^^^^ entity.name.function.sv
      bins c = base + offset;
//                  ^ keyword.operator.arithmetic.sv
      bins d[] = {[0:3]};
//             ^ keyword.operator.assignment.sv
    }
//  ^ punctuation.section.braces.end.sv
  endgroup
endmodule
