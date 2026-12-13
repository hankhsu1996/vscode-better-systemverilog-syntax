// SYNTAX TEST "source-text.sv"

// A macro with two arguments, called with both
`define BANNER(title,note) initial begin $write(title); $write(note); end
//<------- keyword.control.define.sv
//      ^^^^^^ meta.preprocessor.macro-name.sv
//            ^ punctuation.section.group.begin.sv
//             ^^^^^ variable.other.sv
//                  ^ punctuation.separator.comma.sv
//                   ^^^^ variable.other.sv
//                       ^ punctuation.section.group.end.sv
//                         ^^^^^^^ keyword.control.initial.sv
//                                 ^^^^^ keyword.control.begin.sv
//                                       ^^^^^^ entity.name.function.sv
//                                                                    ^^^ keyword.control.end.sv
module banner_demo ();
`BANNER("ready", " ok")
//<------- meta.preprocessor.macro-name.sv
//      ^^^^^^^ string.quoted.double.sv
//               ^^^^^ string.quoted.double.sv
endmodule
