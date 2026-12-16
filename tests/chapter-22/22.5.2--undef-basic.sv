// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

`define FOO "foo"
`undef FOO
//<------ keyword.control.undef.sv
//     ^^^ entity.name.function.preprocessor.sv
