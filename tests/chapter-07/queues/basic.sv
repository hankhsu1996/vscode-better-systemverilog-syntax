// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

int q[$];
//  ^ variable.other.sv
//   ^ punctuation.section.brackets.begin.sv
//    ^ constant.numeric.dollar.sv
//     ^ punctuation.section.brackets.end.sv

endmodule
