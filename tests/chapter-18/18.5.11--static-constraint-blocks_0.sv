// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

class a;
    rand int b;

    static constraint c1 { b == 5; }
//  ^^^^^^ storage.modifier.static.sv
//         ^^^^^^^^^^ storage.type.constraint.sv
endclass


