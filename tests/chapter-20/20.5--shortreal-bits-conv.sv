// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

  shortreal s;

initial begin
  s = $bitstoshortreal($shortrealtobits(12.45));
//    ^^^^^^^^^^^^^^^^ entity.name.function.sv
//                     ^^^^^^^^^^^^^^^^ entity.name.function.sv
//                                      ^^^^^ constant.numeric.real.sv
  $display(":assert: (%0d == 1)", (s > 12.449 && s < 12.451));
end

endmodule
