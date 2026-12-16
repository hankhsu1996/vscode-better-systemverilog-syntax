// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top(input a, input b);

wire w = a & b;
//<---- storage.type.built-in.sv
//   ^ variable.other.sv
//     ^ keyword.operator.assignment.sv
//       ^ variable.other.sv
//         ^ keyword.operator.bitwise.sv
//           ^ variable.other.sv

endmodule
