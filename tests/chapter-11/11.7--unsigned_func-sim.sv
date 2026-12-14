// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

logic [7:0] a;

initial begin
  a = $unsigned(-4);
//    ^^^^^^^^^^^^^ meta.system-tf-call.sv
//    ^^^^^^^^^ entity.name.function.sv
//              ^ keyword.operator.arithmetic.sv
//               ^ constant.numeric.integer.sv
  $display(":assert: (0b11111100 == %d)", a);
end

endmodule
