// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

class a;
    rand int b1, b2;
    constraint c1 { b1 == 5; }
    constraint c2 { if (b1 == 0) b2 == 10;
//                  ^^ keyword.control.if.sv
//                     ^ punctuation.section.group.begin.sv
//                      ^^ variable.other.sv
//                         ^^ keyword.operator.comparison.sv
//                            ^ constant.numeric.integer.sv
//                             ^ punctuation.section.group.end.sv
//                               ^^ variable.other.sv
//                                  ^^ keyword.operator.comparison.sv
//                                     ^^ constant.numeric.integer.sv
//                                       ^ punctuation.terminator.semicolon.sv
                    else b2 == 15;}
//                  ^^^^ keyword.control.else.sv
//                       ^^ variable.other.sv
//                          ^^ keyword.operator.comparison.sv
//                             ^^ constant.numeric.integer.sv
//                               ^ punctuation.terminator.semicolon.sv
endclass
