// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. If the integer value expression is a sized literal constant, it shall be
// an error if the size is different from the enum base type, even if the value is within the
// representable range.
module top();
  // 6.19 says:
  // If the integer value expression is a sized literal constant, it shall
  // be an error if the size is different from the enum base type, even if
  // the value is within the representable range.
  enum logic [2:0] {
//^^^^^^^^^^^^^^^^^^ meta.enum.sv
//^^^^ storage.type.enum.sv
//     ^^^^^ storage.type.built-in.sv
//           ^^^^^ meta.dimension.sv
//                 ^ punctuation.section.braces.begin.sv
    Global = 4'h2,
//  ^^^^^^^^^^^^^^ meta.enum.sv
//  ^^^^^^ variable.other.enummember.sv
//         ^ keyword.operator.assignment.sv
//           ^^^^ constant.numeric.hex.sv
//               ^ punctuation.separator.comma.sv
    Local = 4'h3
//  ^^^^^^^^^^^^ meta.enum.sv
//  ^^^^^ variable.other.enummember.sv
//        ^ keyword.operator.assignment.sv
//          ^^^^ constant.numeric.hex.sv
  } myenum;
//^ meta.enum.sv punctuation.section.braces.end.sv
//  ^^^^^^ variable.other.sv
endmodule
