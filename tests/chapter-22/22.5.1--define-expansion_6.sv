// SYNTAX TEST "source-text.sv"

// A macro call with fewer arguments than the macro has, none of them with a
// default, which is an error
`define BANNER(title,note) initial begin $write(title); $write(note); end
module banner_demo ();
`BANNER("only one")
//<------- entity.name.function.preprocessor.sv
//      ^^^^^^^^^^ string.quoted.double.sv
endmodule
