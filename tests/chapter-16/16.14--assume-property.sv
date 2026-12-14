// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

logic clk;
logic a;

  assume property ( @(posedge clk) (a == 1));
//^^^^^^ keyword.control.assume.sv
//       ^^^^^^^^ keyword.control.property.sv

endmodule
