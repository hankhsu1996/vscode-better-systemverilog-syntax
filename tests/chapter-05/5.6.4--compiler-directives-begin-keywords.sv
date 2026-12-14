// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

`begin_keywords "1364-2001" // use IEEE Std 1364-2001 Verilog keywords
//<--------------- keyword.control.begin-keywords.sv
//              ^^^^^^^^^^^ string.quoted.double.sv
module b_kw();
  reg logic; // OK: "logic" is not a keyword in 1364-2001
endmodule
`end_keywords
//<------------- keyword.control.end-keywords.sv
