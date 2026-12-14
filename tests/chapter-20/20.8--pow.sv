// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

initial begin
  $display(":assert: (%f == 5.0625)", $pow(2.25, 2));
//                                    ^^^^ entity.name.function.sv
//                                         ^^^^ constant.numeric.real.sv
//                                               ^ constant.numeric.integer.sv
end

endmodule
