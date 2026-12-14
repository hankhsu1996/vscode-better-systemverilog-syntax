// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module block_tb ();
  reg [3:0] a = 0;
  wire clk = 0;
  always @(negedge clk) a = ~a;
//       ^^^^^^^^^^^^^^ meta.event-control.sv
//         ^^^^^^^ keyword.other.negedge.sv
endmodule
