// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module class_tb ();
  class test_cls;
    typedef enum {A = 10, B = 20, C = 30, D = 1} e_type;
//  ^^^^^^^ keyword.control.typedef.sv
//          ^^^^ storage.type.enum.sv
//               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.enum.sv
//                                               ^^^^^^ entity.name.type.sv
  endclass

  test_cls test_obj;

  initial begin
    test_obj = new;
    $display(test_obj.C);
  end
endmodule
