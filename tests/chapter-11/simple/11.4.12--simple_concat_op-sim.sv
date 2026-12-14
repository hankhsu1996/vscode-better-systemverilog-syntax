// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top(input [1:0] a, input [1:0] b, output [3:0] c);

assign c = {a, b};
//         ^^^^^^ meta.concatenation.sv
//         ^ punctuation.section.braces.begin.sv
//          ^ variable.other.sv
//           ^ punctuation.separator.comma.sv
//             ^ variable.other.sv
//              ^ punctuation.section.braces.end.sv

endmodule
