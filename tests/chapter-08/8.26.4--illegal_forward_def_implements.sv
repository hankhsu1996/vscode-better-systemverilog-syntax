// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. Implementing forward typedef for an interface class should fail.
module class_tb ();
  typedef interface class ihello;
//^^^^^^^ keyword.control.typedef.sv
//        ^^^^^^^^^ storage.type.interface.sv
//                  ^^^^^ storage.type.class.sv
//                        ^^^^^^ entity.name.type.sv

  class Hello implements ihello;
    virtual function void hello(ihello::int_t val);
//                              ^^^^^^ entity.name.namespace.sv
//                                    ^^ punctuation.separator.scope-resolution.sv
//                                      ^^^^^ entity.name.type.sv
      $display("hello world %d", val);
    endfunction
  endclass

  interface class ihello;
    typedef int int_t;
    pure virtual function void hello(int_t val);
  endclass

  Hello obj;

  initial begin
    obj = new;
    obj.hello();
  end
endmodule
