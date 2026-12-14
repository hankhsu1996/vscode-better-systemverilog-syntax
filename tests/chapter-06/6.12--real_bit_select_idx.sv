// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. It is illegal to do bit select on real data type.
module top();
  real a = 0.5;
  wire [3:0] b;
  wire c;

  assign c = b[a];
//            ^^^ meta.dimension.sv
endmodule
