// SYNTAX TEST "source-text.sv"

// The text between `" and `" in a macro becomes a string literal when the
// macro is used (22.5.1), so it holds the escapes of a string literal (5.9.1)
// and format specifications. A `` in it still joins two tokens. A backslash
// before the newline continues the string onto the next line, as it continues
// the macro text.

`define ESCAPES `"tab\t quote\" slash\\ octal\101 hex\x41 b\b`"
//              ^^ constant.character.escape.sv
//                   ^^ string.quoted.macro.sv constant.character.escape.sv
//                           ^^ string.quoted.macro.sv constant.character.escape.sv
//                                   ^^ string.quoted.macro.sv constant.character.escape.sv
//                                           ^^^^ string.quoted.macro.sv constant.character.escape.sv
//                                                   ^^^^ string.quoted.macro.sv constant.character.escape.sv
//                                                         ^^ string.quoted.macro.sv constant.character.escape.sv
//                                                           ^^ constant.character.escape.sv

`define FORMAT `"count=%0d name=%s`"
//                     ^^^ string.quoted.macro.sv constant.other.placeholder.sv
//                              ^^ string.quoted.macro.sv constant.other.placeholder.sv

`define QUOTED(x) `"say `\`"hi`\`" to x``_end`"
//                      ^^^^ string.quoted.macro.sv constant.character.escape.sv
//                            ^^^^ string.quoted.macro.sv constant.character.escape.sv
//                                     ^^ string.quoted.macro.sv keyword.operator.macro-concatenation.sv
//                                       ^^^^ string.quoted.macro.sv variable.other.sv

`define CONTINUED `"first line \
  second line`"
//^^^^^^^^^^^ string.quoted.macro.sv
//           ^^ string.quoted.macro.sv constant.character.escape.sv

module m;
//<------ storage.type.module.sv - string
endmodule
