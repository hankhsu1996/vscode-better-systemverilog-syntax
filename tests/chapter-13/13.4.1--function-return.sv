// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

  function int add(int a, int b);
//^^^^^^^^ storage.type.function.sv
    return a + b;
  //^^^^^^ storage.type.return.sv
  endfunction

initial
  $display(":assert: (%d == 90)", add(30, 60));

endmodule
