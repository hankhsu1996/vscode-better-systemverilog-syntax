// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module class_tb ();
  class super_cls;
    int s = 2;
    function int incs();
      ++s;
      incs = s;
    endfunction
    function new(int def = 3);
      s = def;
    endfunction
  endclass

  class test_cls extends super_cls;
//               ^^^^^^^ storage.modifier.extends.sv
//                       ^^^^^^^^^ entity.name.type.sv
    int a;
    function new(int def = 42);
      super.new(def + 3);
//    ^^^^^ variable.language.super.sv
//         ^ punctuation.accessor.dot.sv
//          ^^^ entity.name.function.sv
      a = def;
    endfunction
  endclass

  test_cls test_obj;

  initial begin
    test_obj = new(37);

    $display(test_obj.incs());
    $display(test_obj.s);
  end
endmodule
