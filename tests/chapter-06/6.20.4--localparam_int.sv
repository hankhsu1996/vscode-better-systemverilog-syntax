// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  localparam int p = 123;
//^^^^^^^^^^ storage.modifier.localparam.sv
//           ^^^ storage.type.built-in.sv
//               ^ variable.other.constant.sv
//                 ^ keyword.operator.assignment.sv
//                   ^^^ constant.numeric.integer.sv
endmodule
