// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

bit [8*14:1] a;

initial begin
  a = "";
//    ^^ string.quoted.double.sv
  $display(":assert: (1 == %d)", a == 0);
end

endmodule
