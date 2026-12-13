// SYNTAX TEST "source-text.sv"

module structure_arrays_illegal;
  typedef struct {
    shortint row;
    shortint col;
    bit      used;
  } cell_t;

  /* The braces of an array of structures nest once for the array and once for
     each structure, so one flat list is not allowed */
  cell_t pair [2] = '{4, 2, 1, 3, 2, 0};
//                  ^^ punctuation.section.braces.begin.sv
//                    ^ constant.numeric.integer.sv
//                     ^ punctuation.separator.comma.sv
//                       ^ constant.numeric.integer.sv
//                        ^ punctuation.separator.comma.sv
//                          ^ constant.numeric.integer.sv
//                           ^ punctuation.separator.comma.sv
//                             ^ constant.numeric.integer.sv
//                              ^ punctuation.separator.comma.sv
//                                ^ constant.numeric.integer.sv
//                                 ^ punctuation.separator.comma.sv
//                                   ^ constant.numeric.integer.sv
//                                    ^ punctuation.section.braces.end.sv
endmodule
