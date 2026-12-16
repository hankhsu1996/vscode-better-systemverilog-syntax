// SYNTAX TEST "source-text.sv"

// Defaults for the first two of three macro arguments; the call leaves out
// the second
`define PUT(chan=1,label="pkt",body) initial $fdisplay(chan, label, body);
module packets ();
`PUT (2, , 8'h01)
//<---- entity.name.function.preprocessor.sv
//    ^ constant.numeric.integer.sv
//       ^ punctuation.separator.comma.sv
//         ^^^^^ constant.numeric.hex.sv
endmodule
