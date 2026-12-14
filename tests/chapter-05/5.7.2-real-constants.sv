// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  logic [31:0] a;

  initial begin
    a = 1.2;
//      ^^^ constant.numeric.real.sv
    a = 0.1;
//      ^^^ constant.numeric.real.sv
    a = 2394.26331;
//      ^^^^^^^^^^ constant.numeric.real.sv
    a = 1.2E12;           // the exponent symbol can be e or E
//      ^^^^^^ constant.numeric.real.sv
    a = 1.30e-2;
//      ^^^^^^^ constant.numeric.real.sv
    a = 0.1e-0;
//      ^^^^^^ constant.numeric.real.sv
    a = 23E10;
//      ^^^^^ constant.numeric.real.sv
    a = 29E-2;
//      ^^^^^ constant.numeric.real.sv
    a = 236.123_763_e-12; // underscores are ignored
//      ^^^^^^^^^^^^^^^^ constant.numeric.real.sv
  end

endmodule
