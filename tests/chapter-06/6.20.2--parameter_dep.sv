// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  parameter p1 = 123;
//^^^^^^^^^ storage.modifier.parameter.sv
//          ^^ variable.other.constant.sv
//             ^ keyword.operator.assignment.sv
//               ^^^ constant.numeric.integer.sv

  parameter p2 = p1 * 3;
//^^^^^^^^^ storage.modifier.parameter.sv
//          ^^ variable.other.constant.sv
//             ^ keyword.operator.assignment.sv
//               ^^ variable.other.constant.sv
//                  ^ keyword.operator.arithmetic.sv
//                    ^ constant.numeric.integer.sv
endmodule
