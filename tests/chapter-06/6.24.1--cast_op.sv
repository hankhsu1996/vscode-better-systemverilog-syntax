// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  int a = int'(2.1 * 3.7);
//        ^^^ storage.type.built-in.sv
//           ^ punctuation.definition.casting.sv
//            ^ punctuation.section.group.begin.sv
//             ^^^ constant.numeric.real.sv
//                 ^ keyword.operator.arithmetic.sv
//                   ^^^ constant.numeric.real.sv
//                      ^ punctuation.section.group.end.sv
endmodule
