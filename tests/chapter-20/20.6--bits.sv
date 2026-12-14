// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

initial begin
  logic [31:0] val;
  $display(":assert: (%d == 32)", $bits(val));
//                                ^^^^^ entity.name.function.sv
//                                      ^^^ variable.other.sv
end

endmodule
