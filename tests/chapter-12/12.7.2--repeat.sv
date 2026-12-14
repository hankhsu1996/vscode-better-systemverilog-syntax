// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module repeat_tb ();
  int a = 128;
  initial begin
    repeat(a)
//  ^^^^^^^^^ meta.loop-statement.sv
//  ^^^^^^ keyword.control.repeat.sv
    $display("repeat");
  end
endmodule
