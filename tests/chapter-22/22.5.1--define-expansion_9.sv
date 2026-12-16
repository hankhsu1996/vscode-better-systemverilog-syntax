// SYNTAX TEST "source-text.sv"

// Defaults for the first two of three macro arguments; the call leaves out
// the first
`define PUT(chan=1,label="pkt",body) initial $fdisplay(chan, label, body);
//          ^^^^ variable.other.sv
//              ^ keyword.operator.assignment.sv
//               ^ constant.numeric.integer.sv
//                 ^^^^^ variable.other.sv
//                      ^ keyword.operator.assignment.sv
//                       ^^^^^ string.quoted.double.sv
//                             ^^^^ variable.other.sv
module packets ();
`PUT ( , "hdr", 8'hFF )
//<---- entity.name.function.preprocessor.sv
//       ^^^^^ string.quoted.double.sv
endmodule
