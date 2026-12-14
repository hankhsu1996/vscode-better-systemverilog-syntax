// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. Illegal return from fork.
module block_tb ();
  task fork_test;
    fork
//  ^^^^ keyword.control.fork.sv
      #20;
//    ^ punctuation.definition.delay.sv
//     ^^ constant.numeric.integer.sv
      return;
//    ^^^^^^ keyword.control.return.sv
    join_none
//  ^^^^^^^^^ keyword.control.join_none.sv
  endtask
endmodule
