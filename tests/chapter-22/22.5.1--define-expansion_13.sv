// SYNTAX TEST "source-text.sv"

// Defaults for the first and the last of three macro arguments; the call
// leaves out the middle one, which has no default
`define POKE(addr=16'h40, value, note="poke") initial $fdisplay(1, note, addr, value);
//           ^^^^ variable.other.sv
//               ^ keyword.operator.assignment.sv
//                ^^^^^^ constant.numeric.hex.sv
//                        ^^^^^ variable.other.sv
//                               ^^^^ variable.other.sv
//                                   ^ keyword.operator.assignment.sv
//                                    ^^^^^^ string.quoted.double.sv
module packets ();
`POKE (16'h80, , "init")
//<----- entity.name.function.preprocessor.sv
//     ^^^^^^ constant.numeric.hex.sv
//               ^^^^^^ string.quoted.double.sv
endmodule
