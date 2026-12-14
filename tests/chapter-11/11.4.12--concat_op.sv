// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

bit [15:0] a;

bit [7:0] b = 8'b10101100;
bit [7:0] c = 8'b01010011;

initial begin
  a = {b, c};
//    ^^^^^^ meta.concatenation.sv
//    ^ punctuation.section.braces.begin.sv
//     ^ variable.other.sv
//      ^ punctuation.separator.comma.sv
//        ^ variable.other.sv
//         ^ punctuation.section.braces.end.sv
end

endmodule
