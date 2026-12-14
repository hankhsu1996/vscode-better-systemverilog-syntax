// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module block_tb ();
  reg a = 0;
  reg b = 1;

  initial begin
    a <= #10 b;
//  ^ variable.other.sv
//    ^^ keyword.operator.assignment.sv
//       ^ punctuation.definition.delay.sv
//        ^^ constant.numeric.integer.sv
//           ^ variable.other.sv
  end
endmodule
