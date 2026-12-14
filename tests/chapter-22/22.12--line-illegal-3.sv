// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. The number parameter shall be a positive integer that specifies the new
// line number.
`line -12 "somefile" 3
//<----- keyword.control.line.sv
//    ^^^ invalid.illegal.sv
//        ^^^^^^^^^^ string.quoted.double.sv
//                   ^ constant.numeric.integer.sv