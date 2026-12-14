// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module class_tb ();
  interface class ihello;
    pure virtual function void hello();
  endclass

  class Hello implements ihello;
//            ^^^^^^^^^^ storage.modifier.implements.sv
//                       ^^^^^^ entity.name.type.sv
    virtual function void hello();
      $display("hello world");
    endfunction
  endclass

  Hello obj;

  initial begin
    obj = new;
    obj.hello();
  end
endmodule
