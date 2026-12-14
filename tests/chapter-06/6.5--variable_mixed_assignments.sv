// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. Mixing procedural and continuous assignments is illegal.
module top();
  wire clk = 0;
  int v;

  assign v = 12;
//^^^^^^ keyword.control.assign.sv
  always @(posedge clk) v <= ~v;
endmodule
