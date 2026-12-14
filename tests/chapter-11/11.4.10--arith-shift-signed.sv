// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

logic signed [7:0] a, b, c;

initial begin
  a = -120; // 128 + 8
  b = (a <<< 3);
//    ^^^^^^^^^ meta.parenthesis.sv
//       ^^^ keyword.operator.bitwise.shift.sv
  c = (a >>> 3);
//    ^^^^^^^^^ meta.parenthesis.sv
//       ^^^ keyword.operator.bitwise.shift.sv

  $display(":assert: (  64 == %d)", b);
  $display(":assert: ( -15 == %d)", c);
end

endmodule
