// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module directives();
  `line 1 "5.6.4--compiler-directives-debug-line.sv" 1
//^^^^^ keyword.control.line.sv
//      ^ constant.numeric.integer.sv
//        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ string.quoted.double.sv
//                                                   ^ constant.numeric.integer.sv
endmodule
