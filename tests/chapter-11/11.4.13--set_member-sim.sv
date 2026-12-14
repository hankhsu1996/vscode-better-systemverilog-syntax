// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

int a = 12;

initial begin
  $display(":assert: (1 == %d)", a inside {2, 4, 6, 8, 10, 12});
//                                 ^^^^^^ keyword.other.inside.sv
//                                        ^ punctuation.section.braces.begin.sv
//                                                           ^ punctuation.section.braces.end.sv
//                                        ^^^^^^^^^^^^^^^^^^^^ - meta.concatenation.sv
end

endmodule
