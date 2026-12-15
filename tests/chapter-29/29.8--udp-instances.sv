// SYNTAX TEST "source-text.sv"

// An instance of a UDP may give a drive strength and a delay before the name of
// the instance, and the delay may be a single value. The name may be left out.

  module top;
    wire y, s, a, b;
    mux2 u0 (y, s, a, b);
//  ^^^^ entity.name.type.sv
//       ^^ variable.other.sv
    mux2 #5 u1 (y, s, a, b), u2 (y, s, a, b);
//  ^^^^ entity.name.type.sv
//       ^ punctuation.definition.parameter-assignment-or-delay.sv
//        ^ constant.numeric.integer.sv
//          ^^ variable.other.sv
//                           ^^ variable.other.sv
    mux2 #(1, 2) u3 (y, s, a, b);
//  ^^^^ entity.name.type.sv
//         ^ constant.numeric.integer.sv
//               ^^ variable.other.sv
    mux2 (strong0, weak1) u5 (y, s, a, b);
//  ^^^^ meta.udp-instantiation.sv entity.name.type.sv - entity.name.function.sv
//        ^^^^^^^ storage.modifier.strong0.sv
//                 ^^^^^ storage.modifier.weak1.sv
//                        ^^ variable.other.sv
//                            ^ variable.other.sv
    mux2 (pull0, highz1) #(2, 3) u6 (y, s, a, b);
//  ^^^^ entity.name.type.sv
//        ^^^^^ storage.modifier.pull0.sv
//               ^^^^^^ storage.modifier.highz1.sv
//                       ^ punctuation.definition.delay.sv
//                               ^^ variable.other.sv
    mux2 (supply0, supply1) (y, s, a, b);
//  ^^^^ entity.name.type.sv
//                           ^ variable.other.sv
    mux2 u7 [1:0] (y, s, a, b);
//  ^^^^ entity.name.type.sv
//       ^^ variable.other.sv
//                 ^ variable.other.sv
    mux2 #1 u8 [3:0] (y, s, a, b);
//  ^^^^ entity.name.type.sv
//          ^^ variable.other.sv
    mux2 #
      5 u9 (y, s, a, b);
//    ^ constant.numeric.integer.sv
//      ^^ variable.other.sv
    mux2 # /* a delay */ 5 u10 (y, s, a, b);
//                       ^ constant.numeric.integer.sv
    mux2 #(1, 2) (y, s, a, b), (y, s, a, b);
//               ^ punctuation.section.group.begin.sv
//                ^ variable.other.sv
//                           ^ punctuation.separator.comma.sv
//                             ^ punctuation.section.group.begin.sv

    // A UDP instance without a name or a strength is the same tokens as a task
    // call, which may stand after initial on a line before
    initial
      report(a);
//    ^^^^^^ entity.name.function.sv
  endmodule
