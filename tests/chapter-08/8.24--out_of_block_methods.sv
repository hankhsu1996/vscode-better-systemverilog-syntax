// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module class_tb ();
  class test_cls;
    int a;
    extern function void test_method(int val);
  endclass

  function void test_cls::test_method(int val);
//              ^^^^^^^^ entity.name.namespace.sv
//                      ^^ punctuation.separator.scope-resolution.sv
//                        ^^^^^^^^^^^ entity.name.function.sv
    $display("test_method");
    a += val;
  endfunction

  test_cls test_obj;

  initial begin
    test_obj = new;

    test_obj.a = 12;

    $display(test_obj.a);

    test_obj.test_method(9);

    $display(test_obj.a);
  end
endmodule
