// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

initial begin
  logic [31:0] val0 = 32'h00010000;
  logic [31:0] val1 = 32'h00030000;
  logic [31:0] val2 = 32'h00000000;
  $display(":assert: (%d == 1)", $onehot0(val0));
//                               ^^^^^^^^ entity.name.function.sv
//                                        ^^^^ variable.other.sv
  $display(":assert: (%d == 0)", $onehot0(val1));
  $display(":assert: (%d == 1)", $onehot0(val2));
end

endmodule
