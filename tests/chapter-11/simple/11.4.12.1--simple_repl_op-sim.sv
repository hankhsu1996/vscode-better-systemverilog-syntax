// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top(input [1:0] a, output [15:0] b);

assign b = {8{a}};
//         ^^^^^^ meta.concatenation.sv
//         ^ punctuation.section.braces.begin.sv
//          ^ constant.numeric.integer.sv
//           ^ punctuation.section.braces.begin.sv
//            ^ variable.other.sv
//             ^ punctuation.section.braces.end.sv
//              ^ punctuation.section.braces.end.sv

endmodule
