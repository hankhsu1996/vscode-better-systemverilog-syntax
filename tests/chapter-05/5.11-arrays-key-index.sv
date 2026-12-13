// SYNTAX TEST "source-text.sv"

module arrays_key_index;
  bit [3:0] lut [0:7];

  initial
    lut = '{6:9, 1:3, default:0};
//        ^^ punctuation.section.braces.begin.sv
//          ^ constant.numeric.integer.sv
//           ^ punctuation.separator.colon.sv
//            ^ constant.numeric.integer.sv
//             ^ punctuation.separator.comma.sv
//               ^ constant.numeric.integer.sv
//                ^ punctuation.separator.colon.sv
//                 ^ constant.numeric.integer.sv
//                  ^ punctuation.separator.comma.sv
//                    ^^^^^^^ keyword.other.default.sv
//                           ^ punctuation.separator.colon.sv
//                            ^ constant.numeric.integer.sv
//                             ^ punctuation.section.braces.end.sv

endmodule
