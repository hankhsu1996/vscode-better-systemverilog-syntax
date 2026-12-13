// SYNTAX TEST "source-text.sv"

// Macro text that starts with a parenthesis right after the arguments, and
// uses each argument more than once
`define IN_RANGE(x,lo,hi)((x) >= (lo) ? (x) <= (hi) : 1'b0)
//                         ^ variable.other.sv
//                            ^^ keyword.operator.relational.sv
//                                ^^ variable.other.sv
//                                    ^ keyword.operator.ternary.sv
//                                       ^ variable.other.sv
//                                          ^^ keyword.operator.relational.sv
//                                              ^^ variable.other.sv
//                                                  ^ punctuation.separator.colon.sv
//                                                    ^^^^ constant.numeric.binary.sv
