// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  real a = 4.76;
  real b = 0.74;
  var type(a+b) c;
//^^^ storage.modifier.var.sv
//    ^^^^^^^^^ meta.type-reference.sv
//    ^^^^ keyword.other.type.sv
//        ^ punctuation.section.group.begin.sv
//         ^ variable.other.sv
//          ^ keyword.operator.arithmetic.sv
//           ^ variable.other.sv
//            ^ punctuation.section.group.end.sv
//              ^ variable.other.sv
endmodule
