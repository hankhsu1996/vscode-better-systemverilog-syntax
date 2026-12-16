// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

class a;
    rand int b;
//  ^^^^ storage.modifier.rand.sv
//       ^^^ storage.type.built-in.sv
//           ^ variable.other.sv
endclass
