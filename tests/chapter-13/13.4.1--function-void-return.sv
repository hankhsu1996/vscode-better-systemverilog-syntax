// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. Void function returns value.
module top();

  function void add(int a, int b);
//         ^^^^ storage.type.built-in.sv
    $display("%d+%d=", a, b);
    return a + b;
  endfunction

initial
  $display("%d", add(45, 90));

endmodule
