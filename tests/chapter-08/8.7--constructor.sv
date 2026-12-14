// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module class_tb ();
  class test_cls;
    int a;
    function new();
      a = 42;
    endfunction
  endclass

  initial begin
    test_cls test_obj = new;
//                      ^^^ entity.name.function.sv

    $display(":assert:(%d == 42)", test_obj.a);
  end
endmodule
