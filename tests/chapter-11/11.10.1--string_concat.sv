// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

bit [8*14:1] a;
bit [8*14:1] b;

initial begin
  a = "Test";
  b = "TEST";
  $display(":assert: ('TEST' in '%s')", {a, b});
//                                      ^^^^^^ meta.concatenation.sv
  $display(":assert: ('Test' in '%s')", {a, b});
end

endmodule
