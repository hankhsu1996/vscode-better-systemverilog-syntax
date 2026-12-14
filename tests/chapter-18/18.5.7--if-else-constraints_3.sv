// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

class a;
    rand int b1, b2, b3;
    constraint c1 { b1 == 5; }
    constraint c2 { b2 == 3; }
    constraint c3 { if (b1 == 0)
//                  ^^ keyword.control.if.sv
                      if (b2 == 2) b3 == 4;
//                    ^^ keyword.control.if.sv
                      else b3 == 10;}
//                    ^^^^ keyword.control.else.sv
endclass
