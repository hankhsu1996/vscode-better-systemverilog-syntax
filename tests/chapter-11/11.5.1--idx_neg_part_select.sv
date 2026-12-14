// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
logic [15:0] a;
logic [3:0] b;

initial begin
  b = a[11-:4];
//     ^^^^^^^ meta.dimension.sv
//      ^^ constant.numeric.integer.sv
//        ^^ punctuation.separator.minuscolon.sv
//          ^ constant.numeric.integer.sv
end

endmodule
