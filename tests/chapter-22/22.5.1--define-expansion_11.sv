// SYNTAX TEST "source-text.sv"

// Defaults for the first two of three macro arguments; the call leaves out
// the first and the last, which has no default and becomes empty
`define PUT(chan=1,label="pkt",body) initial $fdisplay(chan, label, body);
module packets ();
`PUT (, "hdr", )
//<---- entity.name.function.preprocessor.sv
//    ^ punctuation.separator.comma.sv
//      ^^^^^ string.quoted.double.sv
//           ^ punctuation.separator.comma.sv
endmodule
