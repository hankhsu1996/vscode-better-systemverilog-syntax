// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. It is illegal to use edge event controls on real type.
module top();
  real a = 0.5;
  always @(posedge a)
//^^^^^^ keyword.control.always.sv
//       ^^^^^^^^^^^^ meta.event-control.sv
//       ^ punctuation.definition.event.sv
//        ^ punctuation.section.group.begin.sv
//         ^^^^^^^ keyword.other.posedge.sv
//                 ^ variable.other.sv
//                  ^ punctuation.section.group.end.sv

    $display("posedge");
endmodule
