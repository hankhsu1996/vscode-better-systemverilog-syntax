// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

initial begin
  logic [31:0] val = 32'h70008421;
  $display(":assert: (%d == 7)", $countbits(val, '1));
//                               ^^^^^^^^^^ entity.name.function.sv
//                                          ^^^ variable.other.sv
//                                               ^^ constant.numeric.unbased-unsized.sv
  $display(":assert: (%d == 7)", $countones(val));
//                               ^^^^^^^^^^ entity.name.function.sv
//                                          ^^^ variable.other.sv
  $display(":assert: (%d == 25)", $countbits(val, '0));
//                                ^^^^^^^^^^ entity.name.function.sv
//                                           ^^^ variable.other.sv
//                                                ^^ constant.numeric.unbased-unsized.sv
  $display(":assert: (%d == 32)", $countbits(val, '0, '1));
//                                ^^^^^^^^^^ entity.name.function.sv
//                                           ^^^ variable.other.sv
//                                                ^^ constant.numeric.unbased-unsized.sv
//                                                    ^^ constant.numeric.unbased-unsized.sv
  $display(":assert: (%d == 0)", $countbits(val, 'x, 'z));
//                               ^^^^^^^^^^ entity.name.function.sv
//                                          ^^^ variable.other.sv
//                                               ^^ constant.numeric.unbased-unsized.sv
//                                                   ^^ constant.numeric.unbased-unsized.sv
end

endmodule
