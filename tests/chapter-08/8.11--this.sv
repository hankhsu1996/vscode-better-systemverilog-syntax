// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module class_tb ();
  class test_cls;
    int a;
    task test_method(int a);
      $display("test_method");
      this.a += a;
//    ^^^^ variable.language.this.sv
    endtask
  endclass
endmodule
