// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  byte        a;
  bit   [7:0] b;
  logic [7:0] c;

  initial begin
    a = "a";
//      ^^^ string.quoted.double.sv
//      ^ punctuation.definition.string.begin.sv
//        ^ punctuation.definition.string.end.sv
    b = "b";
//      ^^^ string.quoted.double.sv
//      ^ punctuation.definition.string.begin.sv
//        ^ punctuation.definition.string.end.sv
    c = "c";
//      ^^^ string.quoted.double.sv
//      ^ punctuation.definition.string.begin.sv
//        ^ punctuation.definition.string.end.sv
  end

endmodule
