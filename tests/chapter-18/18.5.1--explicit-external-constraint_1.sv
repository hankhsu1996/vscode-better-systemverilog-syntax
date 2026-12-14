// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. Explicit constraint needs to be defined.
class a;
    rand int b;
    extern constraint c;
//  ^^^^^^ storage.modifier.extern.sv
//         ^^^^^^^^^^ storage.type.constraint.sv
//                    ^ variable.other.sv
//                     ^ punctuation.terminator.semicolon.sv
endclass
