// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

// one-dimensinal array with elements of types
// reg, logic, bit
logic [7:0] mem [0:255];
//    ^^^^^ meta.dimension.sv
//              ^^^^^^^ meta.dimension.sv

endmodule
