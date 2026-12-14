// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

initial begin
  $display(":assert: (%f > 2.718) and (%f < 2.719)", $exp(1), $exp(1));
//                                                   ^^^^ entity.name.function.sv
//                                                        ^ constant.numeric.integer.sv
//                                                            ^^^^ entity.name.function.sv
//                                                                 ^ constant.numeric.integer.sv
end

endmodule
