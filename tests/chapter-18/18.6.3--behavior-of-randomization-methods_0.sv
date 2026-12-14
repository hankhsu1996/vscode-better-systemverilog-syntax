// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

class a;
    static rand int b;
//  ^^^^^^ storage.modifier.static.sv
//         ^^^^ storage.modifier.rand.sv
    constraint c { b > 5; b < 12; }
endclass
