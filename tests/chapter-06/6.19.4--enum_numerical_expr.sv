// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  typedef enum {a, b, c, d} e;

  initial begin
    integer i;
//  ^^^^^^^ storage.type.built-in.sv
//          ^ variable.other.sv
    e val;
//  ^ entity.name.type.sv
//    ^^^ variable.other.sv
    val = a;
//  ^^^ variable.other.sv
//      ^ keyword.operator.assignment.sv
//        ^ variable.other.sv
    i = val * 4;
//  ^ variable.other.sv
//    ^ keyword.operator.assignment.sv
//      ^^^ variable.other.sv
//          ^ keyword.operator.arithmetic.sv
//            ^ constant.numeric.integer.sv
  end
endmodule
