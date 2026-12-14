// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

`timescale 100ps/10ps

module top();
  time a;

  initial begin
    a = 1fs;
//      ^ constant.numeric.integer.sv
//       ^^ constant.numeric.time-unit.sv
    a = 1ps;
//      ^ constant.numeric.integer.sv
//       ^^ constant.numeric.time-unit.sv
    a = 1ns;
//      ^ constant.numeric.integer.sv
//       ^^ constant.numeric.time-unit.sv
    a = 1us;
//      ^ constant.numeric.integer.sv
//       ^^ constant.numeric.time-unit.sv
    a = 1ms;
//      ^ constant.numeric.integer.sv
//       ^^ constant.numeric.time-unit.sv
    a = 1s;
//      ^ constant.numeric.integer.sv
//       ^ constant.numeric.time-unit.sv

    /* real */
    a = 2.1ms;
//      ^^^ constant.numeric.real.sv
//         ^^ constant.numeric.time-unit.sv

  end;

endmodule
