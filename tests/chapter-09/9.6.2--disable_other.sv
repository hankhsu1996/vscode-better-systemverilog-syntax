// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module fork_tb ();
  reg a = 0;
  reg b = 0;
  reg c = 0;
  initial fork
    begin: block
//  ^^^^^ keyword.control.begin.sv
//       ^ punctuation.separator.colon.sv
//         ^^^^^ variable.other.block.sv
      #10 a = 1;
      #10 b = 1;
    end
    #15 disable block;
//  ^ punctuation.definition.delay.sv
//   ^^ constant.numeric.integer.sv
//      ^^^^^^^ keyword.control.disable.sv
//              ^^^^^ variable.other.sv
  join
//^^^^ keyword.control.join.sv
endmodule
