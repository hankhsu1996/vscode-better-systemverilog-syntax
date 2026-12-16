// SYNTAX TEST "source-text.sv"

// A macro that expands to a gate type and a delay taken from its argument
`define TRI_DRV(d) bufif0 #d
//                 ^^^^^^ storage.type.built-in.sv
//                        ^ punctuation.definition.delay.sv
//                         ^ variable.other.sv
module pads ();
`TRI_DRV(4) u_drv (pad, dout, oe_n);
//<-------- entity.name.function.preprocessor.sv
//       ^ constant.numeric.integer.sv
//                 ^^^ variable.other.sv
//                      ^^^^ variable.other.sv
//                            ^^^^ variable.other.sv
`TRI_DRV(2) u_drv2 (pad, dout2, oe2_n), u_drv3 (pad, dout3, oe3_n);
//                                    ^ punctuation.separator.comma.sv
//                                                   ^^^^^ variable.other.sv
endmodule
