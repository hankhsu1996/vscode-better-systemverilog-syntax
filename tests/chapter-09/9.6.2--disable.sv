// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module fork_tb ();
  reg a = 0;
  reg b = 0;
  initial begin: block
    a = 1;
    disable block;
//  ^^^^^^^ keyword.control.disable.sv
//          ^^^^^ variable.other.sv
    b = 1;
  end
endmodule
