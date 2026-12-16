// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module class_tb ();
  class test_cls;
    int a;
    task test_method(int val);
//  ^^^^ storage.type.task.sv
//       ^^^^^^^^^^^ entity.name.function.sv
//                  ^ punctuation.section.group.begin.sv
//                   ^^^ storage.type.built-in.sv
//                       ^^^ variable.other.sv
//                          ^ punctuation.section.group.end.sv
      $display("test_method");
      a += val;
    endtask
//  ^^^^^^ storage.type.task.sv
  endclass

  test_cls test_obj;

  initial begin
    test_obj = new;

    test_obj.a = 12;

    $display(test_obj.a);

    test_obj.test_method(9);
//           ^^^^^^^^^^^ entity.name.function.sv
//                       ^ constant.numeric.integer.sv

    $display(test_obj.a);
  end
endmodule
