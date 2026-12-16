// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. Instantiating abstract class.
module class_tb ();
  virtual class base_cls;
//^^^^^^^ storage.modifier.virtual.sv
//        ^^^^^ storage.type.class.sv
//              ^^^^^^^^ entity.name.type.sv
    pure virtual function void print();
//  ^^^^ storage.modifier.pure.sv
//       ^^^^^^^ storage.modifier.virtual.sv
//               ^^^^^^^^ storage.type.function.sv
//                        ^^^^ storage.type.built-in.sv
//                             ^^^^^ entity.name.function.sv
//                                  ^ punctuation.section.group.begin.sv
//                                   ^ punctuation.section.group.end.sv
  endclass
//^^^^^^^^ storage.type.class.sv

  class test_cls extends base_cls;
    int a = 2;
    virtual function void print();
      $display(a);
    endfunction
  endclass

  base_cls test_obj;

  initial begin
    test_obj = new;

    test_obj.print();
  end
endmodule
