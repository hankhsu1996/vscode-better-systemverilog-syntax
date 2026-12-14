// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  enum {start=10, stop[11:13]} e;
//     ^^^^^^^^^^^^^^^^^^^^^^^ meta.enum.sv
//      ^^^^^ variable.other.enummember.sv
//            ^^ constant.numeric.integer.sv
//                ^^^^ variable.other.enummember.sv
//                    ^^^^^^^ meta.enum-range.sv
//                    ^ punctuation.section.brackets.begin.sv
//                     ^^ constant.numeric.integer.sv
//                       ^ punctuation.separator.colon.sv
//                        ^^ constant.numeric.integer.sv
//                          ^ punctuation.section.brackets.end.sv
endmodule
