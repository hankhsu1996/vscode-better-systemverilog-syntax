// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  typedef enum {a, b, c, d} e;

  initial begin
    e val = a;
    int n = val.num();
//          ^^^ variable.other.sv
//             ^ punctuation.accessor.dot.sv
//              ^^^ entity.name.function.sv
//                 ^ punctuation.section.group.begin.sv
//                  ^ punctuation.section.group.end.sv
  end
endmodule
