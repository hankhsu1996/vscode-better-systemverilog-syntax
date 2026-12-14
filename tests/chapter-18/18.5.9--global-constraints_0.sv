// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

class a;
    rand int v;
endclass

class b;
    rand a aObj;
//  ^^^^ storage.modifier.rand.sv
//       ^ entity.name.type.sv
//         ^^^^ variable.other.sv
    rand int v;

    constraint c { aObj.v < v; }
//                 ^^^^ meta.constraint-block.sv variable.other.sv
//                     ^ punctuation.accessor.dot.sv
//                      ^ variable.other.sv
//                        ^ keyword.operator.relational.sv
endclass
