// SYNTAX TEST "source-text.sv"

// A buf or not gate has one input, its last terminal, and any number of
// outputs before it.

module gates (input logic a, en, output wire y, z, w);
  buf b1 (y, z, a);
//^^^ storage.type.built-in.sv
//    ^^ variable.other.sv
//        ^ variable.other.sv
//              ^ variable.other.sv
//                ^ punctuation.terminator.semicolon.sv
  not #2 n1 (w, a);
//^^^ storage.type.built-in.sv
//    ^ meta.delay.sv punctuation.definition.delay.sv
//       ^^ variable.other.sv
  not (strong0, weak1) (w, en), n2 (z, a);
//^^^ storage.type.built-in.sv
//     ^^^^^^^ storage.modifier.strong0.sv
//              ^^^^^ storage.modifier.weak1.sv
//                         ^^ variable.other.sv
//                              ^^ variable.other.sv
endmodule
