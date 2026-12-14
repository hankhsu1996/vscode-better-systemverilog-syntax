// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

logic clk;
logic a;
logic b;

assert property ( @(posedge clk) a iff b );
//                                 ^^^ keyword.control.iff.sv

endmodule
