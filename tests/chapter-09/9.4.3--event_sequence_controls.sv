// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module block_tb ();
  reg a = 0;
  wire b = 1;
  reg enable = 0;

  initial begin
    #10 enable = 1;
  end

  initial begin
    wait (enable) #10 a = b;
//  ^^^^ keyword.control.wait.sv
  end
endmodule
