// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. Illegal to procedurally assign to wire, IEEE Table 10-1.
module top(input a, input b);

wire w;

// Illegal to procedurally assign to wire, IEEE Table 10-1
initial
  w = #10 a & b;
//^ variable.other.sv
//  ^ keyword.operator.assignment.sv
//    ^ punctuation.definition.delay.sv
//     ^^ constant.numeric.integer.sv
//        ^ variable.other.sv
//          ^ keyword.operator.bitwise.sv
//            ^ variable.other.sv

endmodule
