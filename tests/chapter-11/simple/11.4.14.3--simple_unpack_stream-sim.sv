// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top(input [1:0] a, input [1:0] b, input [1:0] c, output [5:0] d);

  assign d = {<<2 {a, b, c}};
//           ^^^^^^^^^^^^^^^ meta.concatenation.sv
//           ^ punctuation.section.braces.begin.sv
//            ^^ keyword.operator.stream.sv
//              ^ constant.numeric.integer.sv
//                ^^^^^^^^^ meta.concatenation.sv meta.concatenation.sv

endmodule
