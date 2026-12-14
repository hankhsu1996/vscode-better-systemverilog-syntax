// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

logic clk;
logic a;
logic b;

sequence seq;
    @(posedge clk) b ##1 a [=2:10] ##1 b; //should be equal to: b ##1 a ##1 a ##1 a ##1 b
//                         ^^^^^^^ meta.non-consecutive-repetition.sv
//                         ^ punctuation.section.brackets.begin.sv
//                          ^ keyword.operator.non-consecutive-repetition.sv
//                           ^ constant.numeric.integer.sv
//                            ^ punctuation.separator.colon.sv
//                             ^^ constant.numeric.integer.sv
//                               ^ punctuation.section.brackets.end.sv
endsequence

assert property (seq);

endmodule
