// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module case_tb ();
  wire [3:0] a = 4'b1z11;
  reg [3:0] b = 0;
  always @* begin
    casez(a)
//  ^^^^^ keyword.control.casez.sv
      4'b1zzz: b = 1;
      4'b01z?: b = 2;
      4'b001z: b = 3;
      4'b0001: b = 4;
      default b = 0;
    endcase
  end
endmodule
