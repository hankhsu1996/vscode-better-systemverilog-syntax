// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

class a;
    rand int b;
    constraint c { b == 5; };
//  ^^^^^^^^^^ storage.type.constraint.sv
//             ^ variable.other.sv
//               ^ punctuation.section.braces.begin.sv
//                 ^ variable.other.sv
//                   ^^ keyword.operator.comparison.sv
//                      ^ constant.numeric.integer.sv
//                       ^ punctuation.terminator.semicolon.sv
//                         ^ punctuation.section.braces.end.sv
endclass

class a2 extends a;
//       ^^^^^^^ storage.modifier.extends.sv
    rand int b2;
    constraint c2 { b2 == b; }
//  ^^^^^^^^^^ storage.type.constraint.sv
//             ^^ variable.other.sv

endclass
