// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

logic [31:0] arr;

initial begin
  $display(":assert: (%d == 0)", $unpacked_dimensions(arr));
//                               ^^^^^^^^^^^^^^^^^^^^ entity.name.function.sv
//                                                    ^^^ variable.other.sv
  $display(":assert: (%d == 1)", $dimensions(arr));
//                               ^^^^^^^^^^^ entity.name.function.sv
//                                           ^^^ variable.other.sv
  $display(":assert: (%d == 1)", $increment(arr));
//                               ^^^^^^^^^^ entity.name.function.sv
//                                          ^^^ variable.other.sv
  $display(":assert: (%d == 0)", $right(arr));
//                               ^^^^^^ entity.name.function.sv
//                                      ^^^ variable.other.sv
  $display(":assert: (%d == 31)", $left(arr));
//                                ^^^^^ entity.name.function.sv
//                                      ^^^ variable.other.sv
  $display(":assert: (%d == 0)", $low(arr));
//                               ^^^^ entity.name.function.sv
//                                    ^^^ variable.other.sv
  $display(":assert: (%d == 31)", $high(arr));
//                                ^^^^^ entity.name.function.sv
//                                      ^^^ variable.other.sv
  $display(":assert: (%d == 32)", $size(arr));
//                                ^^^^^ entity.name.function.sv
//                                      ^^^ variable.other.sv
end

endmodule
