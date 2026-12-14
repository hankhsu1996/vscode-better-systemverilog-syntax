// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. Specparam assignment to param should be invalid.
module top();
  specparam delay = 50;
//^^^^^^^^^ storage.modifier.specparam.sv
//          ^^^^^ variable.other.constant.sv
//                ^ keyword.operator.assignment.sv
//                  ^^ constant.numeric.integer.sv
  parameter p = delay + 2;
//^^^^^^^^^ storage.modifier.parameter.sv
//          ^ variable.other.constant.sv
//            ^ keyword.operator.assignment.sv
//              ^^^^^ variable.other.constant.sv
//                    ^ keyword.operator.arithmetic.sv
//                      ^ constant.numeric.integer.sv
endmodule
