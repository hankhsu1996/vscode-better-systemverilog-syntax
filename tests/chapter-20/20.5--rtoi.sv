// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

initial begin
  $display(":assert: (%d == 21)", $rtoi(21.37));
//                                ^^^^^ entity.name.function.sv
//                                      ^^^^^ constant.numeric.real.sv
end

endmodule
