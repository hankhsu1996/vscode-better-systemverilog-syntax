// SYNTAX TEST "source-text.sv"

module structure_replication;
  typedef struct {byte lo[2]; byte hi[4];} split_t;
  byte g, h;
  split_t lanes [3];
  struct {shortint x, y;} origin = '{2{0}};

  initial begin
    lanes = '{'{'{g, h}, '{2{h, g}}},
//          ^^ punctuation.section.braces.begin.sv
//            ^^ punctuation.section.braces.begin.sv
//              ^^ punctuation.section.braces.begin.sv
//                ^ variable.other.sv
//                 ^ punctuation.separator.comma.sv
//                   ^ variable.other.sv
//                    ^ punctuation.section.braces.end.sv
//                     ^ punctuation.separator.comma.sv
//                       ^^ punctuation.section.braces.begin.sv
//                         ^ constant.numeric.integer.sv
//                          ^ punctuation.section.braces.begin.sv
//                           ^ variable.other.sv
//                            ^ punctuation.separator.comma.sv
//                              ^ variable.other.sv
//                               ^^^ punctuation.section.braces.end.sv
//                                  ^ punctuation.separator.comma.sv
              '{'{2{g}}, '{4{h}}},
//            ^^ punctuation.section.braces.begin.sv
//              ^^ punctuation.section.braces.begin.sv
//                ^ constant.numeric.integer.sv
//                 ^ punctuation.section.braces.begin.sv
//                  ^ variable.other.sv
//                   ^^ punctuation.section.braces.end.sv
//                     ^ punctuation.separator.comma.sv
//                       ^^ punctuation.section.braces.begin.sv
//                         ^ constant.numeric.integer.sv
//                          ^ punctuation.section.braces.begin.sv
//                           ^ variable.other.sv
//                            ^^^ punctuation.section.braces.end.sv
//                               ^ punctuation.separator.comma.sv
              '{'{h, h}, '{g, h, g, h}}};
//            ^^ punctuation.section.braces.begin.sv
//              ^^ punctuation.section.braces.begin.sv
//                ^ variable.other.sv
//                 ^ punctuation.separator.comma.sv
//                   ^ variable.other.sv
//                    ^ punctuation.section.braces.end.sv
//                     ^ punctuation.separator.comma.sv
//                       ^^ punctuation.section.braces.begin.sv
//                         ^ variable.other.sv
//                          ^ punctuation.separator.comma.sv
//                            ^ variable.other.sv
//                             ^ punctuation.separator.comma.sv
//                               ^ variable.other.sv
//                                ^ punctuation.separator.comma.sv
//                                  ^ variable.other.sv
//                                   ^ punctuation.section.braces.end.sv
//                                    ^ punctuation.section.braces.end.sv
//                                     ^ punctuation.section.braces.end.sv
//                                      ^ punctuation.terminator.semicolon.sv
  end

endmodule
