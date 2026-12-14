// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. Implementing parameter that resolves to an interface class is not allowed.
module class_tb ();
  interface class ihello;
    typedef int int_t;
    pure virtual function void hello(int_t val);
  endclass

  class Hello #(type T = ihello) implements T;
//            ^^^^^^^^^^^^^^^^^^ meta.parameter-port-list.sv
//                               ^^^^^^^^^^ storage.modifier.implements.sv
//                                          ^ entity.name.type.sv
    virtual function void hello(ihello::int_t val);
      $display("hello world %d", val);
    endfunction
  endclass

  Hello obj;

  initial begin
    obj = new;
    obj.hello();
  end
endmodule
