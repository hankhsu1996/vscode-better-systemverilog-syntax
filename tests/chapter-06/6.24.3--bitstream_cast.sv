// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  struct packed {logic [7:0] a; logic [7:0] b; logic [15:0] c;} s;
  integer a = integer'(s);
//^^^^^^^ storage.type.built-in.sv
//        ^ variable.other.sv
//          ^ keyword.operator.assignment.sv
//            ^^^^^^^ storage.type.built-in.sv
//                   ^ punctuation.definition.casting.sv
//                    ^ punctuation.section.group.begin.sv
//                     ^ variable.other.sv
//                      ^ punctuation.section.group.end.sv
endmodule
