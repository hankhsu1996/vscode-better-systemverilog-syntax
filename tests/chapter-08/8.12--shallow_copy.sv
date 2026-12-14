// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module class_tb ();
  class test_cls;
    int a;
    task test_method(int val);
      $display("test_method");
      a += val;
    endtask
  endclass

  test_cls test_obj0;
  test_cls test_obj1;

  initial begin
    test_obj0 = new;

    test_obj0.a = 12;

    $display(test_obj0.a);

    test_obj1 = new test_obj0;
//              ^^^ entity.name.function.sv
//                  ^^^^^^^^^ variable.other.sv

    test_obj0.test_method(9);

    $display(test_obj1.a);
  end
endmodule
