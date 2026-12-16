// SYNTAX TEST "source-text.sv"

module pattern_forms;

  typedef struct { real gain, offset; } cal_t;

  // members named in an order other than their declaration
  cal_t cal = '{offset: 0.5, gain: 3.25};
//^^^^^ entity.name.type.sv
//            ^^ meta.pattern.sv punctuation.section.braces.begin.sv
//              ^^^^^^ variable.other.sv
//                    ^ punctuation.separator.colon.sv
//                      ^^^ constant.numeric.real.sv
//                         ^ punctuation.separator.comma.sv

  // a data type as the key
  longint wide [3] = '{longint: 5};
//                   ^^ meta.pattern.sv punctuation.section.braces.begin.sv
//                     ^^^^^^^ storage.type.built-in.sv
//                            ^ punctuation.separator.colon.sv
//                              ^ constant.numeric.integer.sv

  // a count before the inner braces repeats them
  int twos [6] = '{6{2}};
//               ^^ meta.pattern.sv punctuation.section.braces.begin.sv
//                 ^ constant.numeric.integer.sv
//                  ^ meta.concatenation.sv punctuation.section.braces.begin.sv
//                   ^ constant.numeric.integer.sv
//                    ^ punctuation.section.braces.end.sv

  // every element takes the default
  int lut [5] = '{default: 7};
//^^^ storage.type.built-in.sv
//    ^^^ variable.other.sv
//              ^^ meta.pattern.sv punctuation.section.braces.begin.sv
//                ^^^^^^^ keyword.other.default.sv
//                       ^ punctuation.separator.colon.sv
//                         ^ constant.numeric.integer.sv
//                          ^ punctuation.section.braces.end.sv

  // one value per element, by position
  int taps [3] = '{8, 6, 4};
//               ^^ meta.pattern.sv punctuation.section.braces.begin.sv
//                 ^ constant.numeric.integer.sv
//                  ^ punctuation.separator.comma.sv
//                        ^ punctuation.section.braces.end.sv

endmodule
