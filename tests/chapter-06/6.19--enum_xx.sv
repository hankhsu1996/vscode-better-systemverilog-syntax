// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  enum integer {a=0, b={32{1'bx}}, c=1} val;
//              ^^^^^^^^^^^^^^^^^^^^^^^ meta.enum.sv
//              ^ variable.other.enummember.sv
//                ^ constant.numeric.integer.sv
//                   ^ variable.other.enummember.sv
//                     ^^^^^^^^^^ meta.concatenation.sv
//                                 ^ variable.other.enummember.sv
//                                   ^ constant.numeric.integer.sv
endmodule
