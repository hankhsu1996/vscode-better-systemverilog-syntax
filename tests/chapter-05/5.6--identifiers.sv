// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module identifiers();
  reg shiftreg_a;
//    ^^^^^^^^^^ variable.other.sv
  reg busa_index;
//    ^^^^^^^^^^ variable.other.sv
  reg error_condition;
//    ^^^^^^^^^^^^^^^ variable.other.sv
  reg merge_ab;
//    ^^^^^^^^ variable.other.sv
  reg _bus3;
//    ^^^^^ variable.other.sv
  reg n$657;
//    ^^^^^ variable.other.sv

  /* Should also be case sensitive,
   * should not cause a conflict here
   */
  reg sensitive;
//    ^^^^^^^^^ variable.other.sv

// Because tmLanguage is limited, we cannot distinguish between variables and constants. Therefore,
// we make an educated guess that if the identifier starts with a capital letter, it is a constant.
  reg Sensitive;
//    ^^^^^^^^^ variable.other.constant.sv
endmodule : identifiers
