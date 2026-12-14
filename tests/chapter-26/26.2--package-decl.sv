// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

endmodule

  package mypkg;
//^^^^^^^ storage.type.package.sv
//        ^^^^^ entity.name.namespace.sv
//             ^ punctuation.terminator.semicolon.sv
  function int add(int a, b);
//^^^^^^^^ storage.type.function.sv
    return a + b;
  endfunction
//^^^^^^^^^^^ storage.type.function.sv

  endpackage : mypkg
//^^^^^^^^^^ storage.type.package.sv
//           ^ punctuation.separator.colon.sv
//             ^^^^^ entity.name.namespace.sv
