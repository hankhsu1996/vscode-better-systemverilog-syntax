// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

class a;
    rand int b;
    constraint c { b == 0; }
//  ^^^^^^^^^^ storage.type.constraint.sv
//             ^ variable.other.sv
//               ^ punctuation.section.braces.begin.sv
//                 ^ variable.other.sv
//                   ^^ keyword.operator.comparison.sv
//                      ^ constant.numeric.integer.sv
//                       ^ punctuation.terminator.semicolon.sv
//                         ^ punctuation.section.braces.end.sv
endclass
