// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

virtual class a;
    pure constraint c;
//  ^^^^ storage.modifier.pure.sv
//       ^^^^^^^^^^ storage.type.constraint.sv
//                  ^ variable.other.sv

endclass

class a2 extends a;
    rand int b2;
    constraint c { b2 == 5; }
//  ^^^^^^^^^^ storage.type.constraint.sv
//             ^ variable.other.sv
endclass
