// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top(input [3:0] a, input [3:0] b);
//        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.list-of-port-declarations.sv
//         ^^^^^ storage.modifier.input.sv
//               ^^^^^ meta.dimension.sv
//                     ^ variable.other.sv
//                      ^ punctuation.separator.comma.sv
//                        ^^^^^ storage.modifier.input.sv
//                              ^^^^^ meta.dimension.sv
//                                    ^ variable.other.sv
//                                     ^ punctuation.section.group.end.sv
//                                      ^ punctuation.terminator.semicolon.sv

  wire [3:0] c;
  assign c = a | b;
endmodule
