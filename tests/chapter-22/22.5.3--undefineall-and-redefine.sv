// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

`define FOO "foo"
`undefineall
//<------------ keyword.control.undefineall.sv
`define FOO 5
`undefineall
`define FOO(x,y) (x + y)
