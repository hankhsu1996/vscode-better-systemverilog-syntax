// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

class a;
    rand int b;

    constraint c1 {
        soft b > 4;
        soft b < 12; }

    constraint c2 { disable soft b; soft b == 20; }
//                  ^^^^^^^ keyword.control.disable.sv
//                          ^^^^ keyword.other.soft.sv
//                               ^ variable.other.sv
//                                  ^^^^ keyword.other.soft.sv
endclass
