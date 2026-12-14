// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// It would be better to highlight 'name:' as variable.other.block.sv, but it's not critical.

module block_tb ();
  reg a = 0;
  initial
    name: fork
//  ^^^^ variable.other.block.sv
//      ^ punctuation.separator.colon.sv
      a = 1;
    join: name
//  ^^^^ keyword.control.join.sv
//      ^ punctuation.separator.colon.sv
//        ^^^^ variable.other.block.sv
endmodule
