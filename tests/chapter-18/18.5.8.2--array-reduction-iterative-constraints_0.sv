// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

class a;
    rand int B[5];
    constraint c { B.sum() == 5; }
//                 ^ variable.other.sv
//                  ^ punctuation.accessor.dot.sv
//                   ^^^ entity.name.function.sv
//                      ^ punctuation.section.group.begin.sv
//                       ^ punctuation.section.group.end.sv
//                         ^^ keyword.operator.comparison.sv
//                            ^ constant.numeric.integer.sv
//                             ^ punctuation.terminator.semicolon.sv
endclass
