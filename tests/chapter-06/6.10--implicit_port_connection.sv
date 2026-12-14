// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  wire a = 1;
  wire b = 0;
  wire d;

  test mod(a, b, c);
//^^^^ entity.name.type.sv
//     ^^^ variable.other.sv

  assign d = c;
endmodule

module test(input a, input b, output c);
//         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.list-of-port-declarations.sv
//         ^ punctuation.section.group.begin.sv
//          ^^^^^ storage.modifier.input.sv
//                ^ variable.other.sv
//                 ^ punctuation.separator.comma.sv
//                   ^^^^^ storage.modifier.input.sv
//                         ^ variable.other.sv
//                          ^ punctuation.separator.comma.sv
//                            ^^^^^^ storage.modifier.output.sv
//                                   ^ variable.other.sv
//                                    ^ punctuation.section.group.end.sv
//                                     ^ punctuation.terminator.semicolon.sv
  assign c = a | b;
endmodule
