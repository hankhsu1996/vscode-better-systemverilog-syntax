// SYNTAX TEST "source-text.sv"

// A macro call whose first argument is empty
`define BANNER(title,note) initial begin $write(title); $write(note); end
module banner_demo ();
`BANNER(, " waiting")
//<------- entity.name.function.preprocessor.sv
//     ^ punctuation.section.group.begin.sv
//      ^ punctuation.separator.comma.sv
//        ^^^^^^^^^^ string.quoted.double.sv
endmodule
