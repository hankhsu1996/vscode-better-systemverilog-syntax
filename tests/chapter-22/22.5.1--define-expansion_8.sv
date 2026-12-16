// SYNTAX TEST "source-text.sv"

// A macro call with more arguments than the macro has, which is an error
`define BANNER(title,note) initial begin $write(title); $write(note); end
`BANNER(,,)
//<------- entity.name.function.preprocessor.sv
//      ^ punctuation.separator.comma.sv
//       ^ punctuation.separator.comma.sv
//        ^ punctuation.section.group.end.sv
