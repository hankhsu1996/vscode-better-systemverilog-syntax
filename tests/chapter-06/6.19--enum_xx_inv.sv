// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. An enumerated name with x or z assignments assigned to an enum with no
// explicit data type or an explicit 2-state declaration shall be a syntax error.
module top();
  enum bit [1:0] {a=0, b=2'bxx, c=1} val;
//               ^^^^^^^^^^^^^^^^^^^ meta.enum.sv
//                ^ variable.other.enummember.sv
//                  ^ constant.numeric.integer.sv
//                     ^ variable.other.enummember.sv
//                       ^^^^^ constant.numeric.binary.sv
//                              ^ variable.other.enummember.sv
//                                ^ constant.numeric.integer.sv
endmodule
