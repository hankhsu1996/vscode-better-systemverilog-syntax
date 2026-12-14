// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

class a;
    rand int b1, b2;
    constraint c1 { b1 == 5; }
    constraint c2 { if (b1 == 0) b2 == 10;
//                  ^^ keyword.control.if.sv
                    else if (b1 == 5) b2 == 3;
//                  ^^^^ keyword.control.else.sv
//                       ^^ keyword.control.if.sv
                    else b2 == 15;}
//                  ^^^^ keyword.control.else.sv
endclass
