// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  string a = "test";

  initial begin
    $display("length check: %d\n", a.len());
//                                 ^ variable.other.sv
//                                  ^ punctuation.accessor.dot.sv
//                                   ^^^ entity.name.function.sv
//                                      ^ punctuation.section.group.begin.sv
//                                       ^ punctuation.section.group.end.sv
  end
endmodule
