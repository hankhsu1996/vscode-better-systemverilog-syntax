// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module always_tb ();
  wire a = 0;
  wire b = 0;
  reg q = 0;
  always_ff @(posedge a)
//^^^^^^^^^ keyword.control.always_ff.sv
//          ^^^^^^^^^^^^ meta.event-control.sv
//          ^ punctuation.definition.event.sv
//           ^ punctuation.section.group.begin.sv
//            ^^^^^^^ keyword.other.posedge.sv
//                    ^ variable.other.sv
//                     ^ punctuation.section.group.end.sv
    q <= b;
//    ^^ keyword.operator.assignment.sv
endmodule
