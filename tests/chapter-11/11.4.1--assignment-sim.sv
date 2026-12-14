// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
reg [3:0] a;
reg [3:0] b;
initial begin
  a = 4'd12;
//^ variable.other.sv
//  ^ keyword.operator.assignment.sv
//    ^^^^^ constant.numeric.decimal.sv
  b = 4'd5;
//^ variable.other.sv
//  ^ keyword.operator.assignment.sv
//    ^^^^ constant.numeric.decimal.sv
  $display(":assert: (12 == %d)", a);
  a = b;
  $display(":assert: (5 == %d)", a);
end
endmodule
