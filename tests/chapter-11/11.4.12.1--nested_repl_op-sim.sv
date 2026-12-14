// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

bit [15:0] a;

bit [1:0] b = 2'b10;
bit [1:0] c = 2'b01;
bit [3:0] d = 4'b1111;

initial begin
  a = {{3{b, c}}, d};
//    ^^^^^^^^^^^^^^ meta.concatenation.sv
//     ^^^^^^^^^ meta.concatenation.sv meta.concatenation.sv
//      ^ constant.numeric.integer.sv
//       ^^^^^^ meta.concatenation.sv meta.concatenation.sv meta.concatenation.sv
  $display(":assert: (0b1001100110011111 == %d)", a);
end

endmodule
