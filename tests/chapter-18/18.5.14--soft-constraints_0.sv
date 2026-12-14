// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

class a;
    rand int b;

    constraint c {
        soft b > 4;
//      ^^^^ keyword.other.soft.sv
        soft b < 12; }
//      ^^^^ keyword.other.soft.sv
endclass
