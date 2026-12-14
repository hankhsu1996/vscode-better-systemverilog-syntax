// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
logic [15:0] a;
logic b;

initial begin
  b = a[11];
//     ^^^^ meta.dimension.sv
//      ^^ constant.numeric.integer.sv
end

endmodule
