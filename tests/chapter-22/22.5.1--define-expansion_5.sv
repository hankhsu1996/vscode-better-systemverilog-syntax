// SYNTAX TEST "source-text.sv"

// A macro call whose two arguments are only white space
`define BANNER(title,note) initial begin $write(title); $write(note); end
module banner_demo ();
`BANNER( ,   )
//<------- entity.name.function.preprocessor.sv
//     ^ punctuation.section.group.begin.sv
//       ^ punctuation.separator.comma.sv
//           ^ punctuation.section.group.end.sv
endmodule
