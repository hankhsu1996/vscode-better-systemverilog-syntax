// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  logic [31:0] a;

  initial begin
    a = 659;      // is a decimal number
//      ^^^ constant.numeric.integer.sv
    a = 'h 837FF; // is a hexadecimal number
//      ^^^^^^^^ constant.numeric.hex.sv
    a = 'o7460;   // is an octal number
//      ^^^^^^ constant.numeric.octal.sv
  end

endmodule
