// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  typedef enum {a, b, c, d} e;

  initial begin
    e val;
//  ^ entity.name.type.sv
//    ^^^ variable.other.sv
    val = a;
//  ^^^ variable.other.sv
//      ^ keyword.operator.assignment.sv
//        ^ variable.other.sv
    val = e'(val+1);
//  ^^^ variable.other.sv
//      ^ keyword.operator.assignment.sv
//        ^ entity.name.type.sv
//         ^ punctuation.definition.casting.sv
//          ^ punctuation.section.group.begin.sv
//           ^^^ variable.other.sv
//              ^ keyword.operator.arithmetic.sv
//               ^ constant.numeric.integer.sv
//                ^ punctuation.section.group.end.sv
  end
endmodule
