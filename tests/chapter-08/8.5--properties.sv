// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module class_tb ();
  class test_cls;
    int a;
//  ^^^ storage.type.built-in.sv
//      ^ variable.other.sv
  endclass

  test_cls test_obj;

  initial begin
    test_obj = new;
//             ^^^ entity.name.function.sv

    test_obj.a = 12;
//          ^ punctuation.accessor.dot.sv
//           ^ variable.other.sv

    $display(":assert:(%d == 12)", test_obj.a);
  end
endmodule
