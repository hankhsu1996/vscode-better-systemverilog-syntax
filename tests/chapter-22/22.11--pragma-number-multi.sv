// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

`pragma pragma_number_other a = 123, b = 4
//<------- keyword.control.pragma.sv
//      ^^^^^^^^^^^^^^^^^^^ entity.other.attribute-name.sv
//                          ^ entity.other.attribute-name.sv
//                            ^ keyword.operator.assignment.sv
//                              ^^^ constant.numeric.integer.sv
//                                 ^ punctuation.separator.comma.sv
//                                   ^ entity.other.attribute-name.sv
//                                     ^ keyword.operator.assignment.sv
//                                       ^ constant.numeric.integer.sv
