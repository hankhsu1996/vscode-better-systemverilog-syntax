// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top(input [15:0] a, output [3:0] b);

  assign b = a[15-:4];
//           ^ variable.other.sv
//            ^^^^^^^ meta.dimension.sv
//            ^ punctuation.section.brackets.begin.sv
//             ^^ constant.numeric.integer.sv
//               ^^ punctuation.separator.minuscolon.sv
//                 ^ constant.numeric.integer.sv
//                  ^ punctuation.section.brackets.end.sv

endmodule
