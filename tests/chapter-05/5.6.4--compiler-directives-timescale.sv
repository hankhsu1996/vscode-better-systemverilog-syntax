// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

`timescale 1 ns / 1 ps
//<---------- keyword.control.timescale.sv
//         ^ constant.numeric.integer.sv
//           ^^ constant.numeric.time-unit.sv
//              ^ punctuation.separator.slash.sv
//                ^ constant.numeric.integer.sv
//                  ^^ constant.numeric.time-unit.sv

module ts();
endmodule
