// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module fork_tb ();
  reg a = 0;
  reg b = 0;
  reg c = 0;
  initial begin
    fork
      #50 a = 1;
      #100 b = 1;
      #150 c = 1;
    join_any
    disable fork;
//  ^^^^^^^ keyword.control.disable.sv
//          ^^^^ keyword.control.fork.sv
  end
endmodule
