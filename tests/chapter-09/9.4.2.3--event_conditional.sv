// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module block_tb ();
  wire clk = 0;
  wire en = 0;
  wire a = 0;
  reg y;
  always @(posedge clk iff en == 1)
//         ^^^^^^^ keyword.other.posedge.sv
//                 ^^^ variable.other.sv
//                     ^^^ keyword.control.iff.sv
//                         ^^ variable.other.sv
//                            ^^ keyword.operator.comparison.sv
//                               ^ constant.numeric.integer.sv
    y <= a;
endmodule
