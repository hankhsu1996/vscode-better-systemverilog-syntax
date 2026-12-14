// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
logic [15:0] a = 16'h1000;
logic b;
logic c;

initial begin
  b = a[12];
//     ^^^^ meta.dimension.sv
//      ^^ constant.numeric.integer.sv
  c = a[5];
//     ^^^ meta.dimension.sv
//      ^ constant.numeric.integer.sv
  $display(":assert: (1 == %d)", b);
  $display(":assert: (0 == %d)", c);
end

endmodule
