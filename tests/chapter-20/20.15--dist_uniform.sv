// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

initial begin
  integer seed = 1234;
  $display("%d", $dist_uniform(seed, 0, 100));
//               ^^^^^^^^^^^^^ entity.name.function.sv
//                             ^^^^ variable.other.sv
//                                   ^ constant.numeric.integer.sv
//                                      ^^^ constant.numeric.integer.sv
end

endmodule
