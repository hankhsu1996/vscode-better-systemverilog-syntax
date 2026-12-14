// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. The first character of a simple identifier shall not be a digit or $.
module identifiers();
  reg $dollar;
//    ^^^^^^^ - variable.other.sv
  reg 0number;
//    ^^^^^^^ - variable.other.sv
endmodule
