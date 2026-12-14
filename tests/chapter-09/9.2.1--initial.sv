// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module initial_tb ();
  reg a = 0;
  initial
//^^^^^^^ keyword.control.initial.sv
    a = 1;
endmodule
