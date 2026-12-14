// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

bit [15:0] a;

bit [7:0] b = 8'h89;
bit [7:0] c = 8'h12;

initial begin
  a = {b, c};
//    ^^^^^^ meta.concatenation.sv
//    ^ punctuation.section.braces.begin.sv
//     ^ variable.other.sv
//      ^ punctuation.separator.comma.sv
//        ^ variable.other.sv
//         ^ punctuation.section.braces.end.sv
  $display(":assert: (0x8912 == %d)", a);
end

endmodule
