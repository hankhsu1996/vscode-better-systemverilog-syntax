// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top(input [7:0] a, output [7:0] b);

reg [7:0] mem [0:255];
//  ^^^^^ meta.dimension.sv
//            ^^^^^^^ meta.dimension.sv

assign b = mem[a];
//         ^^^ variable.other.sv
//            ^ punctuation.section.brackets.begin.sv
//             ^ variable.other.sv
//              ^ punctuation.section.brackets.end.sv

endmodule
