// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top(input a, input b);

wire w;

assign #10 w = a & b;
//<------ keyword.control.assign.sv
//     ^ punctuation.definition.delay.sv
//      ^^ constant.numeric.integer.sv
//         ^ variable.other.sv
//           ^ keyword.operator.assignment.sv
//             ^ variable.other.sv
//               ^ keyword.operator.bitwise.sv
//                 ^ variable.other.sv

endmodule
