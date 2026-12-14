// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

`line 1 "somefile" 2
//<----- keyword.control.line.sv
//    ^ constant.numeric.integer.sv
//      ^^^^^^^^^^ string.quoted.double.sv
//                 ^ constant.numeric.integer.sv
`line 123 "someother" 1
`line 8273 "somefile" 0
`resetall
//<--------- keyword.control.resetall.sv
`line 5 "foo" 2
