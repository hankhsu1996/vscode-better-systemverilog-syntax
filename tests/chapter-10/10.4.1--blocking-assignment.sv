// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

logic a = 3;
//<----- storage.type.built-in.sv
//    ^ variable.other.sv
//      ^ keyword.operator.assignment.sv
//        ^ constant.numeric.integer.sv
logic b = 2;
//<----- storage.type.built-in.sv
//    ^ variable.other.sv
//      ^ keyword.operator.assignment.sv
//        ^ constant.numeric.integer.sv

initial begin
  a = 1;
//^ variable.other.sv
//  ^ keyword.operator.assignment.sv
//    ^ constant.numeric.integer.sv
  b = a;
//^ variable.other.sv
//  ^ keyword.operator.assignment.sv
//    ^ variable.other.sv
  $display(":assert: (%d == %d)", a, b);
end

endmodule
