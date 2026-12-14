// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top(input logic a);

  assume #0 (a != 0);
//^^^^^^ keyword.control.assume.sv
//       ^ punctuation.definition.delay.sv
//        ^ constant.numeric.integer.sv
//           ^ variable.other.sv
//             ^^ keyword.operator.comparison.sv
//                ^ constant.numeric.integer.sv

endmodule
