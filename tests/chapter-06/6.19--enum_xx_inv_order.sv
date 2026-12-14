// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. An unassigned enumerated name that follows an enum name with x or z
// assignments shall be a syntax error.
module top();
  enum integer {a=0, b={32{1'bx}}, c} val;
//^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.enum.sv
//              ^ variable.other.enummember.sv
//               ^ keyword.operator.assignment.sv
//                ^ constant.numeric.integer.sv
//                 ^ punctuation.separator.comma.sv
//                   ^ variable.other.enummember.sv
//                    ^ keyword.operator.assignment.sv
//                     ^^^^^^^^^^ meta.concatenation.sv
//                               ^ punctuation.separator.comma.sv
//                                 ^ variable.other.enummember.sv
endmodule
