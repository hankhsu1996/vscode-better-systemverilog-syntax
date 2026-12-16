// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module class_tb ();
  class a_cls;
    const int c = 12;
//  ^^^^^ storage.modifier.const.sv
//        ^^^ storage.type.built-in.sv
//            ^ variable.other.sv
//              ^ keyword.operator.assignment.sv
//                ^^ constant.numeric.integer.sv
  endclass
endmodule
