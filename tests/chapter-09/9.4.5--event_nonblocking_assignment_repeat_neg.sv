// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module block_tb ();
  reg a = 0;
  reg b = 1;
  wire clk = 0;

  initial begin
    a = repeat(-3) @(posedge clk) b;
//      ^^^^^^ keyword.control.repeat.sv
//                 ^^^^^^^^^^^^^^ meta.event-control.sv
  end
endmodule
