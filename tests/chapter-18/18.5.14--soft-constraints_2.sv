// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. Soft constraints can only be specified on random variables; they may not
// be specified for randc variables.
class a;
    randc int b;
//  ^^^^^ storage.modifier.randc.sv

    constraint c {
        soft b > 4;
        soft b < 12; }
endclass
