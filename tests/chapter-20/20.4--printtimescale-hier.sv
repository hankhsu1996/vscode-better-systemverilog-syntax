// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

`timescale 1 ms / 1 us

module top();

initial
  $printtimescale(mod0.m);
//^^^^^^^^^^^^^^^ entity.name.function.sv
//                ^^^^ variable.other.sv
//                     ^ variable.other.sv

endmodule

`timescale 1 us / 1 ns

module mod0();
  mod1 m();
endmodule

`timescale 1 ns / 1 ps

module mod1();
initial
  $display("mod1");
endmodule
