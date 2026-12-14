// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module always_tb ();
  wire a = 0;
  reg b = 0;
  always_comb
//^^^^^^^^^^^ keyword.control.always_comb.sv
    b = ~a;
endmodule
