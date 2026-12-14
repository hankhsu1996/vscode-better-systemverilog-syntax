// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  bit [8 * 3 - 1 : 0] a = "hi0";
//                        ^^^^^ string.quoted.double.sv
//                        ^ punctuation.definition.string.begin.sv
//                            ^ punctuation.definition.string.end.sv
  // Note as of January 2020 several commercial simulators do not support unpacked byte
  // assignment from strings:
  byte      b[3 : 0] = "hi2";
//                     ^^^^^ string.quoted.double.sv
//                     ^ punctuation.definition.string.begin.sv
//                         ^ punctuation.definition.string.end.sv

endmodule
