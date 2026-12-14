// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

`default_nettype none
module identifiers();

  reg \cpu3 ;
//    ^^^^^ variable.other.sv
  wire reference_test;
//     ^^^^^^^^^^^^^^ variable.other.sv

  assign reference_test = cpu3;
//       ^^^^^^^^^^^^^^ variable.other.sv
//                        ^^^^ variable.other.sv

endmodule
