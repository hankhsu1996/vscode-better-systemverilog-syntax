// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module case_tb ();
  wire [3:0] a = 0;
  reg [3:0] b = 0;
  always @* begin
    case (a)
//  ^^^^^^^^ meta.case-statement.sv
//  ^^^^ keyword.control.case.sv
//       ^ punctuation.section.group.begin.sv
//        ^ variable.other.sv
//         ^ punctuation.section.group.end.sv
      4'h0: b = 12;
//    ^^^^^^^^^^^^^ meta.case-statement.sv
//    ^^^^ constant.numeric.hex.sv
//        ^ punctuation.separator.colon.sv
//          ^ variable.other.sv
//            ^ keyword.operator.assignment.sv
//              ^^ constant.numeric.integer.sv
      4'h3: b = 4;
//    ^^^^^^^^^^^^ meta.case-statement.sv
      4'hf: b = 8;
//    ^^^^^^^^^^^^ meta.case-statement.sv
      default b = 0;
//    ^^^^^^^^^^^^^^ meta.case-statement.sv
//    ^^^^^^^ keyword.control.default.sv
      4'h1: if (a) b = 1;
//          ^^ keyword.control.if.sv
    endcase
//  ^^^^^^^ meta.case-statement.sv
//  ^^^^^^^ keyword.control.endcase.sv
  end
endmodule
