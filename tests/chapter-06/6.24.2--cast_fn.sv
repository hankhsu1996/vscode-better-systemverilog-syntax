// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  int a;
  initial
    if (! $cast(a, 2.1 * 3.7))
//        ^^^^^^^^^^^^^^^^^^^ meta.system-tf-call.sv
//        ^^^^^ entity.name.function.sv
//             ^ punctuation.section.group.begin.sv
//              ^ variable.other.sv
//               ^ punctuation.separator.comma.sv
//                 ^^^ constant.numeric.real.sv
//                     ^ keyword.operator.arithmetic.sv
//                       ^^^ constant.numeric.real.sv
//                          ^ punctuation.section.group.end.sv
      $display("cast failed");
endmodule
