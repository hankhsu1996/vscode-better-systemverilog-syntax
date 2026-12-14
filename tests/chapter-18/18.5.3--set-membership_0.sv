// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

class a;
    rand int b;
    constraint c { b inside {3, 10}; }
//                 ^ variable.other.sv
//                   ^^^^^^ keyword.other.inside.sv
//                                 ^ punctuation.terminator.semicolon.sv
endclass
