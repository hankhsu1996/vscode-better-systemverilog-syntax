// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module parallel_tb ();
  reg a = 0;
  reg b = 0;
  reg c = 0;
  initial
    fork
//  ^^^^ keyword.control.fork.sv
      a = 1;
      b = 0;
      c = 1;
    join_none
//  ^^^^^^^^^ keyword.control.join_none.sv
endmodule
