// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

logic [31:0] arr [15:0];

initial begin
  $display(":assert: (%d == 2)", $dimensions(arr));
//                               ^^^^^^^^^^^ entity.name.function.sv
//                                           ^^^ variable.other.sv
  $display(":assert: (%d == 1)", $increment(arr, 2));
//                               ^^^^^^^^^^ entity.name.function.sv
//                                          ^^^ variable.other.sv
//                                               ^ constant.numeric.integer.sv
  $display(":assert: (%d == 0)", $right(arr, 2));
//                               ^^^^^^ entity.name.function.sv
//                                      ^^^ variable.other.sv
//                                           ^ constant.numeric.integer.sv
  $display(":assert: (%d == 31)", $left(arr, 2));
//                                ^^^^^ entity.name.function.sv
//                                      ^^^ variable.other.sv
//                                           ^ constant.numeric.integer.sv
  $display(":assert: (%d == 0)", $right(arr, 1));
//                               ^^^^^^ entity.name.function.sv
//                                      ^^^ variable.other.sv
//                                           ^ constant.numeric.integer.sv
  $display(":assert: (%d == 15)", $left(arr, 1));
//                                ^^^^^ entity.name.function.sv
//                                      ^^^ variable.other.sv
//                                           ^ constant.numeric.integer.sv
  $display(":assert: (%d == 0)", $low(arr, 2));
//                               ^^^^ entity.name.function.sv
//                                    ^^^ variable.other.sv
//                                         ^ constant.numeric.integer.sv
  $display(":assert: (%d == 31)", $high(arr, 2));
//                                ^^^^^ entity.name.function.sv
//                                      ^^^ variable.other.sv
//                                           ^ constant.numeric.integer.sv
  $display(":assert: (%d == 32)", $size(arr, 2));
//                                ^^^^^ entity.name.function.sv
//                                      ^^^ variable.other.sv
//                                           ^ constant.numeric.integer.sv
end

endmodule
