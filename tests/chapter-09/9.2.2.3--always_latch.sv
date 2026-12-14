// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module always_tb ();
  wire a = 0;
  wire b = 0;
  reg q = 0;
  always_latch
//^^^^^^^^^^^^ keyword.control.always_latch.sv
    if(a) q <= b;
endmodule
