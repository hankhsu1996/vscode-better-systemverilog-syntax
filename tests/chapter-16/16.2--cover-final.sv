// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

logic a = 1;

  cover final (a != 0);
//^^^^^ keyword.control.cover.sv
//      ^^^^^ keyword.control.final.sv
//             ^ variable.other.sv
//               ^^ keyword.operator.comparison.sv
//                  ^ constant.numeric.integer.sv

endmodule
