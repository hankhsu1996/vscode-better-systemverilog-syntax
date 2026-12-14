// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  enum {a, b, c} val;
//^^^^^^^^^^^^^^ meta.enum.sv
//     ^ punctuation.section.braces.begin.sv
//      ^ 	variable.other.enummember.sv
//       ^ punctuation.separator.comma.sv
//         ^ 	variable.other.enummember.sv
//          ^ punctuation.separator.comma.sv
//            ^ 	variable.other.enummember.sv
//             ^ punctuation.section.braces.end.sv
//               ^^^ variable.other.sv
endmodule
