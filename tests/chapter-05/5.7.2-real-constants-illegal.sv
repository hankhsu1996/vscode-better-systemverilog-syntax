// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. Real literal constants must have at least one digit on each side of the
// decimal point.
module top();
  logic [31:0] a;

  initial begin
    a = .12;
//      ^^^ - constant.numeric.real.sv
    a = 9.;
//      ^^ - constant.numeric.real.sv
    a = 4.E3;
//      ^^^^ - constant.numeric.real.sv
    a = .2e-7;
//      ^^^^^ - constant.numeric.real.sv
  end

endmodule
