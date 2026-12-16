// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

  function int test(int val);
//^^^^^^^^ storage.type.function.sv
//         ^^^ storage.type.built-in.sv
//             ^^^^ entity.name.function.sv
//                 ^ punctuation.section.group.begin.sv
//                  ^^^ storage.type.built-in.sv
//                      ^^^ variable.other.sv
//                         ^ punctuation.section.group.end.sv
    return val + 1;
  endfunction

initial
  $display(":assert: (%d == 2)", test(1));

endmodule
