// SYNTAX TEST "source-text.sv"

module structures;
  typedef struct {
    int  count;
    byte code;
  } entry_t;

  entry_t head;

  initial begin
    head = '{int:4, byte:2};
//         ^^ punctuation.section.braces.begin.sv
//           ^^^ storage.type.built-in.sv
//              ^ punctuation.separator.colon.sv
//               ^ constant.numeric.integer.sv
//                ^ punctuation.separator.comma.sv
//                  ^^^^ storage.type.built-in.sv
//                      ^ punctuation.separator.colon.sv
//                       ^ constant.numeric.integer.sv
//                        ^ punctuation.section.braces.end.sv

    head = '{byte:7, default:3};
//         ^^ punctuation.section.braces.begin.sv
//           ^^^^ storage.type.built-in.sv
//               ^ punctuation.separator.colon.sv
//                ^ constant.numeric.integer.sv
//                 ^ punctuation.separator.comma.sv
//                   ^^^^^^^ keyword.other.default.sv
//                          ^ punctuation.separator.colon.sv
//                           ^ constant.numeric.integer.sv
//                            ^ punctuation.section.braces.end.sv

    head = '{ 12, 5};
//         ^^ punctuation.section.braces.begin.sv
//            ^^ constant.numeric.integer.sv
//              ^ punctuation.separator.comma.sv
//                ^ constant.numeric.integer.sv
//                 ^ punctuation.section.braces.end.sv
  end

endmodule
