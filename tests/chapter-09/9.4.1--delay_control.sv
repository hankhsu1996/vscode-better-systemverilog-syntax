// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module block_tb ();
  reg [3:0] a = 0;
  initial begin
    #10 a = 'h1;
//  ^ punctuation.definition.delay.sv
//   ^^ constant.numeric.integer.sv
//      ^ variable.other.sv
//        ^ keyword.operator.assignment.sv
//          ^^^ constant.numeric.hex.sv
    #10 a = 'h2;
//  ^ punctuation.definition.delay.sv
//   ^^ constant.numeric.integer.sv
//      ^ variable.other.sv
//        ^ keyword.operator.assignment.sv
//          ^^^ constant.numeric.hex.sv
    #10 a = 'h3;
    #10 a = 'h4;
  end
endmodule
