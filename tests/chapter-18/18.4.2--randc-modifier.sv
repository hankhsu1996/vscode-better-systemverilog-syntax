// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

class a;
    randc int b;
//  ^^^^^ storage.modifier.randc.sv
//        ^^^ storage.type.built-in.sv
//            ^ variable.other.sv
endclass
