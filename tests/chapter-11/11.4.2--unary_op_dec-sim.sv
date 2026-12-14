// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

int a = 12;

initial begin
  a--;
//^ variable.other.sv
// ^^ keyword.operator.incdec.sv
  $display(":assert: (11 == %d)", a);
end

endmodule
