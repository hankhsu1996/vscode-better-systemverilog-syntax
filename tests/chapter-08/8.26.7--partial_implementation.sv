// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module class_tb ();
  interface class ihello;
    pure virtual function void hello();
    pure virtual function void world();
//  ^^^^ storage.modifier.pure.sv
//       ^^^^^^^ storage.modifier.virtual.sv
//               ^^^^^^^^ storage.type.function.sv
//                        ^^^^ storage.type.built-in.sv
//                             ^^^^^ entity.name.function.sv
  endclass

  virtual class vhello implements ihello;
    virtual function void hello();
      $display("hello");
    endfunction
    pure virtual function void world();
//  ^^^^ storage.modifier.pure.sv
//       ^^^^^^^ storage.modifier.virtual.sv
//               ^^^^^^^^ storage.type.function.sv
//                        ^^^^ storage.type.built-in.sv
//                             ^^^^^ entity.name.function.sv
  endclass

  class helloworld extends vhello;
    virtual function void world();
      $display("world");
    endfunction
  endclass

  helloworld obj;

  initial begin
    obj = new;

    obj.hello();
    obj.world();
  end
endmodule
