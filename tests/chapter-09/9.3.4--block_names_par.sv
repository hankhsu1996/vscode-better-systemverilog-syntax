// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module block_tb ();
  reg a = 0;
  initial
    fork: name
//  ^^^^ keyword.control.fork.sv
//      ^ punctuation.separator.colon.sv
//        ^^^^ variable.other.block.sv
      a = 1;
    join: name
//  ^^^^ keyword.control.join.sv
//      ^ punctuation.separator.colon.sv
//        ^^^^ variable.other.block.sv
endmodule
