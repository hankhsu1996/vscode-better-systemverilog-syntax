// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module fork_tb ();
  reg a = 0;
  reg b = 0;
  initial begin
    fork
      begin
        #50 a = 1;
        #50 a = 0;
        #50 a = 1;
      end
      begin
        #50 b = 1;
        #50 b = 0;
        #50 b = 1;
      end
    join_none
    wait fork;
//  ^^^^ keyword.control.wait.sv
//       ^^^^ keyword.control.fork.sv
  end
endmodule
