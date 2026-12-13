// SYNTAX TEST "source-text.sv"

module array_literal_replication();
  byte stripe_rows[0:2][0:3] = '{3{'{2{7, 1}}}};
//                             ^^ punctuation.section.braces.begin.sv
//                               ^ constant.numeric.integer.sv
//                                ^ punctuation.section.braces.begin.sv
//                                 ^^ punctuation.section.braces.begin.sv
//                                   ^ constant.numeric.integer.sv
//                                    ^ punctuation.section.braces.begin.sv
//                                     ^ constant.numeric.integer.sv
//                                      ^ punctuation.separator.comma.sv
//                                        ^ constant.numeric.integer.sv
//                                         ^ punctuation.section.braces.end.sv
//                                          ^ punctuation.section.braces.end.sv
//                                           ^ punctuation.section.braces.end.sv
//                                            ^ punctuation.section.braces.end.sv
endmodule
