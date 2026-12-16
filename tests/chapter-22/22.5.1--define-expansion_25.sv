// SYNTAX TEST "source-text.sv"

// A string built by a macro, with escaped quotes around its arguments
`define SHOW_PATH(dir,file) `"open `\`"dir/file`\`" now`"
//                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ string.quoted.macro.sv
//                          ^^ constant.character.escape.sv
//                                 ^^^^ constant.character.escape.sv
//                                             ^^^^ constant.character.escape.sv
//                                                     ^^ constant.character.escape.sv
module paths ();
initial $display(`SHOW_PATH(work,run1));
//               ^^^^^^^^^^ entity.name.function.preprocessor.sv
endmodule
