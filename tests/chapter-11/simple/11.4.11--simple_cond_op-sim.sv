// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top(input a, output b);

assign b = (a) ? 0 : 1;
//         ^ punctuation.section.group.begin.sv
//          ^ variable.other.sv
//           ^ punctuation.section.group.end.sv
//             ^ keyword.operator.ternary.sv
//               ^ constant.numeric.integer.sv
//                 ^ punctuation.separator.colon.sv
//                   ^ constant.numeric.integer.sv

endmodule
