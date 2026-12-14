// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
logic [7:0] mem [0:1023];
logic [7:0] a;

initial begin
  a = mem[123];
//       ^^^^^ meta.dimension.sv
//        ^^^ constant.numeric.integer.sv
end

endmodule
