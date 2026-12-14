// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top(input [3:0] a, output b);

  assign b = a[2];
//           ^ variable.other.sv
//            ^^^ meta.dimension.sv
//            ^ punctuation.section.brackets.begin.sv
//             ^ constant.numeric.integer.sv
//              ^ punctuation.section.brackets.end.sv

endmodule
