// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. All compiler directives shall be considered predefined macro names; it
// shall be illegal to redefine a compiler directive as a macro name.
`define define "illegal"
