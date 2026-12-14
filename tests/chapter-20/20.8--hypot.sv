// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

initial begin
  $display("%f", $hypot(2.1, 3.7));
//               ^^^^^^ entity.name.function.sv
//                      ^^^ constant.numeric.real.sv
//                           ^^^ constant.numeric.real.sv
end

endmodule
