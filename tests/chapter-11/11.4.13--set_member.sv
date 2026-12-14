// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

int a;
int b = 12;
localparam c = 5;
localparam d = 7;

initial begin
  a = b inside {c, d};
//    ^ variable.other.sv
//      ^^^^^^ keyword.other.inside.sv
//             ^ punctuation.section.braces.begin.sv
//                  ^ punctuation.section.braces.end.sv
//             ^^^^^^ - meta.concatenation.sv
end

endmodule
