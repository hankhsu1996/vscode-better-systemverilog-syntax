// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. The integers in `timescale arguments specify an order of magnitude for the
// size of the value; the valid integers are 1, 10, and 100.
`timescale 9 ns / 1 ps
//         ^ constant.numeric.integer.sv
//           ^^ constant.numeric.time-unit.sv
//              ^ punctuation.separator.slash.sv
//                ^ constant.numeric.integer.sv
//                  ^^ constant.numeric.time-unit.sv
