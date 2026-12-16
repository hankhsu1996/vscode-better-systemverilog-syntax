// SYNTAX TEST "source-text.sv"

// A call that leaves out a trailing macro argument with no default, which is
// an error
`define PUT(chan=1,label="pkt",body) initial $fdisplay(chan, label, body);
module packets ();
`PUT ( 2 ) // error: body has no default
//<---- entity.name.function.preprocessor.sv
//     ^ constant.numeric.integer.sv
//         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ comment.line.sv
endmodule
