// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

class a;
    rand int b1, b2;
    constraint c1 { b1 inside {3, 10}; }
    constraint c2 { b2 inside {3, 10}; }
    constraint c3 { unique {b1, b2}; }
//                  ^^^^^^ keyword.other.unique.sv
//                         ^ punctuation.section.braces.begin.sv
//                          ^^ variable.other.sv
//                            ^ punctuation.separator.comma.sv
//                              ^^ variable.other.sv
//                                ^ punctuation.section.braces.end.sv
//                                 ^ punctuation.terminator.semicolon.sv
endclass
