// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

logic a;

initial begin
  a <= 2;
//^ variable.other.sv
//  ^^ keyword.operator.assignment.sv
//     ^ constant.numeric.integer.sv
end

endmodule
