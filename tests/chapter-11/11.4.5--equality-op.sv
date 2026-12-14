// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

reg [7:0] a, b, c, d, e, f;

initial begin
  a = 8'b1101x001;
//  ^ keyword.operator.assignment.sv
  b = 8'b1101x000;
//  ^ keyword.operator.assignment.sv
  c = 8'b1101z001;
//  ^ keyword.operator.assignment.sv
  d = 8'b1101z000;
//  ^ keyword.operator.assignment.sv
  e = 8'b11011001;
//  ^ keyword.operator.assignment.sv
  f = 8'b11011000;
//  ^ keyword.operator.assignment.sv

  $display(":assert: (0 == %d)", a == b);
//                                 ^^ keyword.operator.comparison.sv
  $display(":assert: (0 == %d)", c == d);
//                                 ^^ keyword.operator.comparison.sv
  $display(":assert: (0 == %d)", e == f);
//                                 ^^ keyword.operator.comparison.sv

  $display(":assert: (0 == %d)", a === b);
//                                 ^^^ keyword.operator.comparison.sv
  $display(":assert: (0 == %d)", c === d);
//                                 ^^^ keyword.operator.comparison.sv
  $display(":assert: (0 == %d)", e === f);
//                                 ^^^ keyword.operator.comparison.sv
end

endmodule
