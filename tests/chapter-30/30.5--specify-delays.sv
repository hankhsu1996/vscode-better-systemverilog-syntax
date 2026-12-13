// SYNTAX TEST "source-text.sv"

// A path delay is one value or a list of two, three, six or twelve values.
// Each value is a number, a specparam or a min:typ:max triple (30.5, 30.5.1).

module pad_cell (input oe, a, sel, output pad, mon);
  specify
    // All twelve transitions, x included, written inline
    (a => pad) = (21, 19, 26, 23, 30, 28,
//  ^ punctuation.section.group.begin.sv
//     ^^ keyword.operator.parallel-path.sv
//           ^ punctuation.section.group.end.sv
//             ^ keyword.operator.assignment.sv
//               ^ punctuation.section.group.begin.sv
//                ^^ constant.numeric.integer.sv
//                  ^ punctuation.separator.comma.sv
                  22, 24, 20, 18, 27, 25);
//                ^^ constant.numeric.integer.sv
//                                    ^^ constant.numeric.integer.sv
//                                      ^ punctuation.section.group.end.sv
//                                       ^ punctuation.terminator.semicolon.sv

    // One triple for every transition
    (oe => pad) = 8:12:19;
//                ^ constant.numeric.integer.sv
//                 ^ punctuation.separator.colon.sv
//                  ^^ constant.numeric.integer.sv
//                    ^ punctuation.separator.colon.sv
//                     ^^ constant.numeric.integer.sv
    (sel => mon) = 4;
//                 ^ constant.numeric.integer.sv

    specparam slow = 9:11:16, fast=3:5:8;
//  ^^^^^^^^^ storage.modifier.specparam.sv
//            ^^^^ variable.other.constant.sv
//                 ^ keyword.operator.assignment.sv
//                   ^ constant.numeric.integer.sv
//                    ^ punctuation.separator.colon.sv
//                     ^^ constant.numeric.integer.sv
//                       ^ punctuation.separator.colon.sv
//                        ^^ constant.numeric.integer.sv
//                          ^ punctuation.separator.comma.sv
//                            ^^^^ variable.other.constant.sv
//                                ^ keyword.operator.assignment.sv
//                                 ^ constant.numeric.integer.sv
//                                  ^ punctuation.separator.colon.sv
//                                    ^ punctuation.separator.colon.sv
//                                      ^ punctuation.terminator.semicolon.sv

    // Rise, fall and turn-off, then rise and fall, from specparams
    (oe => mon) = (fast, slow, slow);
//                 ^^^^ variable.other.constant.sv
//                       ^^^^ variable.other.constant.sv
//                             ^^^^ variable.other.constant.sv
    (sel, a *> mon) = (slow, fast);
//          ^^ keyword.operator.full-path.sv
//                     ^^^^ variable.other.constant.sv
//                           ^^^^ variable.other.constant.sv

    // Among 0, 1 and z, specparams and numbers mixed
    specparam lo_hi = 6, hi_lo = 7,
      lo_z = 9, z_hi = 8;
//    ^^^^ variable.other.constant.sv
//              ^^^^ variable.other.constant.sv
    (a => mon) = (lo_hi, hi_lo, lo_z, z_hi, 10, 12);
//                ^^^^^ variable.other.constant.sv
//                       ^^^^^ variable.other.constant.sv
//                              ^^^^ variable.other.constant.sv
//                                    ^^^^ variable.other.constant.sv
//                                          ^^ constant.numeric.integer.sv
//                                              ^^ constant.numeric.integer.sv

    // Three triples written inline
    (sel => pad) = (2:3:5, 3:4:6, 4:6:8);
//                  ^ constant.numeric.integer.sv
//                   ^ punctuation.separator.colon.sv
//                       ^ punctuation.separator.comma.sv
//                                ^ constant.numeric.integer.sv
//                                    ^ constant.numeric.integer.sv
//                                     ^ punctuation.section.group.end.sv
  endspecify
endmodule
