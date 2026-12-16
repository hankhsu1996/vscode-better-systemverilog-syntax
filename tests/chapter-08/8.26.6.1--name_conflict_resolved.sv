// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module class_tb ();
  interface class ihello;
    pure virtual function void hello();
//  ^^^^ storage.modifier.pure.sv
//       ^^^^^^^ storage.modifier.virtual.sv
//               ^^^^^^^^ storage.type.function.sv
//                        ^^^^ storage.type.built-in.sv
//                             ^^^^^ entity.name.function.sv
  endclass

  interface class itest;
    pure virtual function void hello();
//  ^^^^ storage.modifier.pure.sv
//       ^^^^^^^ storage.modifier.virtual.sv
//               ^^^^^^^^ storage.type.function.sv
//                        ^^^^ storage.type.built-in.sv
//                             ^^^^^ entity.name.function.sv
  endclass

  class Hello implements ihello, itest;
    virtual function void hello();
      $display(":assert:(True)");
    endfunction
  endclass

  Hello obj;

  initial begin
    obj = new;
    obj.hello();
  end
endmodule
