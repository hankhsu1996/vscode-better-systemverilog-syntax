// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top #(p = 12);
//         ^^^^^^^^^ meta.parameter-port-list.sv
//         ^ punctuation.definition.parameter-port-list.sv
//          ^ punctuation.section.group.begin.sv
//           ^ variable.other.constant.sv
//             ^ keyword.operator.assignment.sv
//               ^^ constant.numeric.integer.sv
//                 ^ punctuation.section.group.end.sv
endmodule
