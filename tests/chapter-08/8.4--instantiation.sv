// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module class_tb ();
  class test_cls;
//^^^^^ storage.type.class.sv
//      ^^^^^^^^ entity.name.type.sv
//              ^ punctuation.terminator.semicolon.sv
    int a;
//  ^^^ storage.type.built-in.sv
//      ^ variable.other.sv
  endclass
//^^^^^^^^ storage.type.class.sv

  test_cls test_obj;
//^^^^^^^^ entity.name.type.sv
//         ^^^^^^^^ variable.other.sv

  initial begin
    if(test_obj == null) test_obj = new;
//                 ^^^^ constant.language.null.sv
//                                  ^^^ entity.name.function.sv
  end
endmodule
