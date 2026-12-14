// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module class_tb ();
  class test_cls;
    int a;
    function new(int def = 42);
//  ^^^^^^^^ storage.type.function.sv
//           ^^^ entity.name.function.sv
      a = def;
    endfunction
  endclass

  initial begin
    test_cls test_obj = new(37);
//                      ^^^ entity.name.function.sv

    $display(":assert:(%d == 37)", test_obj.a);
  end
endmodule
