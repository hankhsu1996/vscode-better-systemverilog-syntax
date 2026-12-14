// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

`pragma foo something, somethingelse = 7, "abcdef", ( hello, ( "world", pr = 4, "gm" ) ), a
//<------- keyword.control.pragma.sv
//      ^^^ entity.other.attribute-name.sv
//          ^^^^^^^^^ variable.other.sv
//                     ^^^^^^^^^^^^^ entity.other.attribute-name.sv
//                                   ^ keyword.operator.assignment.sv
//                                     ^ constant.numeric.integer.sv
//                                        ^^^^^^^^ string.quoted.double.sv
//                                                    ^^^^^ variable.other.sv
//                                                             ^^^^^^^ string.quoted.double.sv
//                                                                      ^^ entity.other.attribute-name.sv
//                                                                         ^ keyword.operator.assignment.sv
//                                                                           ^ constant.numeric.integer.sv
//                                                                              ^^^^ string.quoted.double.sv
