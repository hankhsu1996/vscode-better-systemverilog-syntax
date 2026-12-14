// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

bit [7:0] _bit;
//  ^^^^^ meta.dimension.sv
logic [7:0] _logic;
reg [7:0] _reg;

endmodule
