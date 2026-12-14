// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  string a = "Test";
  int b = a.len();
//         ^ punctuation.accessor.dot.sv
//          ^^^ entity.name.function.sv
//             ^ punctuation.section.group.begin.sv
//              ^ punctuation.section.group.end.sv
endmodule
