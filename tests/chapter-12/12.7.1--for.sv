// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module for_tb ();
  initial begin
    for (int i = 0; i < 256; i++)
//  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.for.sv
//  ^^^ keyword.control.for.sv
//       ^^^ storage.type.built-in.sv
//           ^ variable.other.sv
//             ^ keyword.operator.assignment.sv
//               ^ constant.numeric.integer.sv
//                ^ punctuation.terminator.semicolon.sv
//                  ^ variable.other.sv
//                    ^ keyword.operator.relational.sv
//                      ^^^ constant.numeric.integer.sv
//                         ^ punctuation.terminator.semicolon.sv
//                           ^ variable.other.sv
//                            ^^ keyword.operator.incdec.sv
    $display("%d", i);
  end
endmodule
