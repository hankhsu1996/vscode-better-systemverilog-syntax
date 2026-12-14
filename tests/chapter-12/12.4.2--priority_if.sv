// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module if_tb ();
  wire [3:0] a = 0;
  reg [1:0] b = 0;
  always @* begin
    priority if (a[0] == 0) b = 1;
//  ^^^^^^^^ keyword.control.priority.sv
//           ^^^^^^^^^^^^^^ meta.conditional-statement.sv
    else if (a[1] == 0) b = 2;
//  ^^^^ keyword.control.else.sv
//       ^^^^^^^^^^^^^^ meta.conditional-statement.sv
//       ^^ keyword.control.if.sv
  end
endmodule
