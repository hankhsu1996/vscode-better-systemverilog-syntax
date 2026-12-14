// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

bit [15:0] a;

bit [1:0] b = 2'b10;

initial begin
  a = {8{b}};
//    ^^^^^^ meta.concatenation.sv
//     ^ constant.numeric.integer.sv
//      ^^^ meta.concatenation.sv meta.concatenation.sv
  $display(":assert: (0b1010101010101010 == %d)", a);
end

endmodule
