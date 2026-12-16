// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module class_tb ();
  class test_cls;
    static int s = 24;
//  ^^^^^^ storage.modifier.static.sv
//         ^^^ storage.type.built-in.sv
  endclass

  test_cls test_obj0;
  test_cls test_obj1;

  initial begin
    test_obj0 = new;
    test_obj1 = new;

    test_obj0.s = 12;
    $display(test_obj0.s);
    test_obj0.s = 13;
    $display(test_obj1.s);
  end
endmodule
