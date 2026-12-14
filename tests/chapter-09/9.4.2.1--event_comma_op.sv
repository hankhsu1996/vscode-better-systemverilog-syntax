// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module block_tb ();
  wire a = 0;
  wire b = 0;
  wire c = 0;
  wire d = 0;
  reg out;
  always @(a, b, c, d)
//       ^^^^^^^^^^^^^ meta.event-control.sv
//         ^ variable.other.sv
//          ^ punctuation.separator.comma.sv
//            ^ variable.other.sv
//             ^ punctuation.separator.comma.sv
    out = (a | b) & (c | d);
endmodule
