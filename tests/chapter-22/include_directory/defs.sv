// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

`define define_var "define_var"
//<------- keyword.control.define.sv
//      ^^^^^^^^^^ 	meta.preprocessor.macro-name.sv
//                 ^^^^^^^^^^^^ string.quoted.double.sv
`define TWO_PLUS_TWO 5
//<------- keyword.control.define.sv
//      ^^^^^^^^^^^^ 	meta.preprocessor.macro-name.sv
//                   ^ constant.numeric.integer.sv
