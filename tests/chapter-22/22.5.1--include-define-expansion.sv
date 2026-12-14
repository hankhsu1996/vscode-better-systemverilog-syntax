// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

`define foo(the_file) `"the_file`"
//                    ^^^^^^^^^^^^ string.quoted.macro.sv
//                    ^^ constant.character.escape.sv
//                              ^^ constant.character.escape.sv
`include `foo(dummy_include.sv)
