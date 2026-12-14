// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

class a;
    rand int B[5];
    constraint c { foreach ( B [ i ] ) B[i] == 5; }
//                 ^^^^^^^ keyword.control.foreach.sv
//                         ^ punctuation.section.group.begin.sv
//                           ^ variable.other.constant.sv
//                             ^ punctuation.section.brackets.begin.sv
//                               ^ variable.other.sv
//                                 ^ punctuation.section.brackets.end.sv
//                                   ^ punctuation.section.group.end.sv
//                                     ^ variable.other.constant.sv
//                                      ^ punctuation.section.brackets.begin.sv
//                                       ^ variable.other.sv
//                                        ^ punctuation.section.brackets.end.sv
//                                          ^^ keyword.operator.comparison.sv
//                                             ^ constant.numeric.integer.sv
//                                              ^ punctuation.terminator.semicolon.sv
endclass
