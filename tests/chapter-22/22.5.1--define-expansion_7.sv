// SYNTAX TEST "source-text.sv"

// A call with empty parentheses gives one empty argument, too few for a macro
// with two, which is an error
`define BANNER(title,note) initial begin $write(title); $write(note); end
`BANNER()
//<------- entity.name.function.preprocessor.sv
//     ^ punctuation.section.group.begin.sv
//      ^ punctuation.section.group.end.sv
