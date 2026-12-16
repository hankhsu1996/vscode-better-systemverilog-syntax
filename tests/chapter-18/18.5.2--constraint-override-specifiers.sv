// SYNTAX TEST "source-text.sv"

// The :initial, :extends and :final specifiers of a constraint, in a block, a
// prototype and an external block

  class packet extends frame;
    rand int len;
    constraint :extends :final c_len { len < 64; }
//             ^ punctuation.separator.colon.sv
//              ^^^^^^^ storage.modifier.extends.sv
//                      ^ punctuation.separator.colon.sv
//                       ^^^^^ storage.modifier.final.sv
//                             ^^^^^ variable.other.sv
//                                   ^ punctuation.section.braces.begin.sv
    extern constraint :initial c_mode;
//                    ^ punctuation.separator.colon.sv
//                     ^^^^^^^ storage.modifier.initial.sv
//                             ^^^^^^ variable.other.sv
//                                   ^ punctuation.terminator.semicolon.sv
    int after;
//  ^^^ storage.type.built-in.sv
//      ^^^^^ variable.other.sv
  endclass

  constraint :initial packet::c_mode { len > 0; }
//           ^ punctuation.separator.colon.sv
//            ^^^^^^^ storage.modifier.initial.sv
//                          ^^ punctuation.separator.scope-resolution.sv
//                            ^^^^^^ variable.other.sv
//                                   ^ punctuation.section.braces.begin.sv

  module after_constraint;
//^^^^^^ storage.type.module.sv
  endmodule
