// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
parameter int i = $;

initial begin
  $display(":assert: (%d == 0)", $isunbounded(1));
//                               ^^^^^^^^^^^^ entity.name.function.sv
//                                            ^ constant.numeric.integer.sv
  $display(":assert: (%d == 1)", $isunbounded(i));
//                               ^^^^^^^^^^^^ entity.name.function.sv
//                                            ^ variable.other.sv
end

endmodule
