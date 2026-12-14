// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module if_tb ();
  wire a = 0;
  reg b = 0;
  always @* begin
    if (a) b = 1;
//  ^^^^^^ meta.conditional-statement.sv
//  ^^ keyword.control.if.sv
//     ^ punctuation.section.group.begin.sv
//      ^ variable.other.sv
//       ^ punctuation.section.group.end.sv
    else b = 0;
//  ^^^^ keyword.control.else.sv
  end
endmodule
