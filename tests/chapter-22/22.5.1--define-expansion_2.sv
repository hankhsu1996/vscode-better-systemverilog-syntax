// SYNTAX TEST "source-text.sv"

// A macro call whose second argument is empty
`define BANNER(title,note) initial begin $write(title); $write(note); end
module banner_demo ();
`BANNER("reset done ", )
//<------- entity.name.function.preprocessor.sv
//      ^^^^^^^^^^^^^ string.quoted.double.sv
//                   ^ punctuation.separator.comma.sv
//                     ^ punctuation.section.group.end.sv
endmodule
