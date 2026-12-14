// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module class_tb ();
  interface class ihello;
    pure virtual function void hello();
  endclass

  interface class itest;
    pure virtual function void test();
  endclass

  class Hello implements ihello, itest;
//            ^^^^^^^^^^ storage.modifier.implements.sv
//                       ^^^^^^ entity.name.type.sv
//                             ^ punctuation.separator.comma.sv
//                               ^^^^^ entity.name.type.sv

    virtual function void hello();
      $display("hello world");
    endfunction
    virtual function void test();
      $display("test");
    endfunction
  endclass

  Hello obj;

  initial begin
    obj = new;
    obj.hello();
    obj.test();
  end
endmodule
