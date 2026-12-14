// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module always_tb ();
  logic a = 0;
  always #5 a = ~a;
//^^^^^^ keyword.control.always.sv
//       ^ punctuation.definition.delay.sv
//        ^ constant.numeric.integer.sv
endmodule
