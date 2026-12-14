// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module case_tb ();
  reg [3:0] a = 0;
  reg [3:0] b = 0;
  always @* begin
    case(a) inside
//  ^^^^ keyword.control.case.sv
//          ^^^^^^ keyword.control.inside.sv
      1, 3: b = 1;
//    ^ constant.numeric.integer.sv
//     ^ punctuation.separator.comma.sv
//       ^ constant.numeric.integer.sv
      4'b01??, [5:6]: b = 2;
//    ^^^^^^^ constant.numeric.binary.sv
//           ^ punctuation.separator.comma.sv
//             ^ punctuation.section.brackets.begin.sv
//              ^ constant.numeric.integer.sv
//               ^ punctuation.separator.colon.sv
//                 ^ punctuation.section.brackets.end.sv
      default b = 3;
    endcase
  end
endmodule
