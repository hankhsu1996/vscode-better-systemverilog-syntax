// SYNTAX TEST "source-text.sv"

module structure_arrays;
  typedef struct {
    shortint row;
    shortint col;
    bit      used;
  } cell_t;

  cell_t path [3] = '{'{0, 0, 1}, '{0, 1, 1}, '{1, 1, 0}};
//                  ^^ punctuation.section.braces.begin.sv
//                    ^^ punctuation.section.braces.begin.sv
//                      ^ constant.numeric.integer.sv
//                       ^ punctuation.separator.comma.sv
//                         ^ constant.numeric.integer.sv
//                          ^ punctuation.separator.comma.sv
//                            ^ constant.numeric.integer.sv
//                             ^ punctuation.section.braces.end.sv
//                              ^ punctuation.separator.comma.sv
//                                ^^ punctuation.section.braces.begin.sv
//                                  ^ constant.numeric.integer.sv
//                                   ^ punctuation.separator.comma.sv
//                                     ^ constant.numeric.integer.sv
//                                      ^ punctuation.separator.comma.sv
//                                        ^ constant.numeric.integer.sv
//                                         ^ punctuation.section.braces.end.sv
//                                          ^ punctuation.separator.comma.sv
//                                            ^^ punctuation.section.braces.begin.sv
//                                              ^ constant.numeric.integer.sv
//                                               ^ punctuation.separator.comma.sv
//                                                 ^ constant.numeric.integer.sv
//                                                  ^ punctuation.separator.comma.sv
//                                                    ^ constant.numeric.integer.sv
//                                                     ^ punctuation.section.braces.end.sv
//                                                      ^ punctuation.section.braces.end.sv

endmodule
