// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  wire [3:0] a = 8;
  wire [3:0] b = 5;

  assign c = | (a | b);
//^^^^^^ keyword.control.assign.sv
endmodule
