// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

bit [8*14:1] a;

initial begin
  a = "Test";
//    ^^^^^^ string.quoted.double.sv
  $display(":assert: ('Test' == '%0s')", a);
end

endmodule
