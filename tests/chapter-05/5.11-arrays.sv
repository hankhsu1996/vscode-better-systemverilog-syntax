// SYNTAX TEST "source-text.sv"

module array_literal_rows();
  shortint lut[0:1][0:3] = '{'{4{9}},'{5,6,7,8}};
//                         ^^ punctuation.section.braces.begin.sv
//                           ^^ punctuation.section.braces.begin.sv
//                             ^ constant.numeric.integer.sv
//                              ^ punctuation.section.braces.begin.sv
//                               ^ constant.numeric.integer.sv
//                                ^ punctuation.section.braces.end.sv
//                                 ^ punctuation.section.braces.end.sv
//                                  ^ punctuation.separator.comma.sv
//                                   ^^ punctuation.section.braces.begin.sv
//                                     ^ constant.numeric.integer.sv
//                                      ^ punctuation.separator.comma.sv
//                                       ^ constant.numeric.integer.sv
//                                        ^ punctuation.separator.comma.sv
//                                         ^ constant.numeric.integer.sv
//                                          ^ punctuation.separator.comma.sv
//                                           ^ constant.numeric.integer.sv
//                                            ^ punctuation.section.braces.end.sv
//                                             ^ punctuation.section.braces.end.sv
endmodule
