// SYNTAX TEST "source-text.sv"

// A macro used as the bound of an unpacked dimension
`define BEATS 4
module burst ();
logic [7:0] beat_q [0:`BEATS-1];
//                  ^ constant.numeric.integer.sv
//                   ^ punctuation.separator.colon.sv
//                    ^^^^^^ entity.name.function.preprocessor.sv
//                           ^ constant.numeric.integer.sv
endmodule
