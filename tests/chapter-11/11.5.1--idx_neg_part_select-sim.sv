// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
logic [15:0] a = 16'h1234;
logic [7:0] b;

initial begin
  b = a[15-:8];
//     ^^^^^^^ meta.dimension.sv
//      ^^ constant.numeric.integer.sv
//        ^^ punctuation.separator.minuscolon.sv
//          ^ constant.numeric.integer.sv
  $display(":assert: (0x12 == 0x%x)", b);
end

endmodule
