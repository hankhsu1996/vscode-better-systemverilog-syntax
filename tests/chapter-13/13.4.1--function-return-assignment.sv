// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

  function int add(int a, int b);
//^^^^^^^^ storage.type.function.sv
//         ^^^ storage.type.built-in.sv
//             ^^^ entity.name.function.sv
    add = a + b;
//  ^^^ variable.other.sv
  endfunction

initial
  $display(":assert: (%d == 90)", add(30, 60));

endmodule
