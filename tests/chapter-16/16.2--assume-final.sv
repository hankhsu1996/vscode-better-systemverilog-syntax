// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top(input logic a);

  assume final (a != 0);
//^^^^^^ keyword.control.assume.sv
//       ^^^^^ keyword.control.final.sv
//              ^ variable.other.sv
//                ^^ keyword.operator.comparison.sv
//                   ^ constant.numeric.integer.sv

endmodule
