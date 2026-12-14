// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

class a;
    rand int b1, b2;
    constraint c1 { b1 == 5; }
    constraint c2 { b1 == 5 -> b2 == 10; }
//                  ^^ variable.other.sv
//                     ^^ keyword.operator.comparison.sv
//                        ^ constant.numeric.integer.sv
//                          ^^ keyword.operator.constraint.sv
//                             ^^ variable.other.sv
//                                ^^ keyword.operator.comparison.sv
//                                   ^^ constant.numeric.integer.sv
//                                     ^ punctuation.terminator.semicolon.sv
endclass
