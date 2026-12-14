// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. Distribution shall not be applied to randc variables.
class a;
    randc int b;
    constraint c { b dist {3 := 0, 10 := 5}; }
//                 ^ variable.other.sv
//                   ^^^^ keyword.other.dist.sv
//                        ^ punctuation.section.braces.begin.sv
//                         ^ constant.numeric.integer.sv
//                           ^^ keyword.operator.dist.sv
//                              ^ constant.numeric.integer.sv
//                               ^ punctuation.separator.comma.sv
//                                 ^^ constant.numeric.integer.sv
//                                    ^^ keyword.operator.dist.sv
//                                       ^ constant.numeric.integer.sv
//                                        ^ punctuation.section.braces.end.sv
//                                         ^ punctuation.terminator.semicolon.sv
endclass
