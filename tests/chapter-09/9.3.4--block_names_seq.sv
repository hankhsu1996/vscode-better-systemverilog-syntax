// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module block_tb ();
  reg a = 0;
  reg b = 0;
  reg c = 0;
  initial
    begin: name
//       ^ punctuation.separator.colon.sv
//         ^^^^ variable.other.block.sv
      a = 1;
      b = a;
      c = b;
    end: name
//     ^ punctuation.separator.colon.sv
//       ^^^^ variable.other.block.sv
endmodule
