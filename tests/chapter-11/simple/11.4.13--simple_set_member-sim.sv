// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top(input [3:0] a, output b);

assign b = (a inside {2, 3, 4, 5});
//         ^ punctuation.section.group.begin.sv
//          ^ variable.other.sv
//            ^^^^^^ keyword.other.inside.sv
//                   ^ punctuation.section.braces.begin.sv
//                              ^ punctuation.section.braces.end.sv
//                   ^^^^^^^^^^^^ - meta.concatenation.sv
//                               ^ punctuation.section.group.end.sv

endmodule
