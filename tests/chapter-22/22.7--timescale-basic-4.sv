// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. The time_precision argument shall be at least as precise as the time_unit
// argument; it cannot specify a longer unit of time than time_unit.
`timescale 1 ns / 10 ns
//         ^ constant.numeric.integer.sv
//           ^^ constant.numeric.time-unit.sv
//              ^ punctuation.separator.slash.sv
//                ^^ constant.numeric.integer.sv
//                   ^^ constant.numeric.time-unit.sv
