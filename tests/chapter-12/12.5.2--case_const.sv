// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module case_tb ();
  wire [3:0] a = 0;
  reg [3:0] b = 0;
  always @* begin
    case(1)
//  ^^^^ meta.case-statement.sv
//       ^ constant.numeric.integer.sv
      a[0] : b = 1;
//    ^ variable.other.sv
//     ^^^ meta.dimension.sv
      a[1] : b = 2;
      a[2] : b = 3;
      a[3] : b = 4;
      default b = 0;
    endcase
  end
endmodule
