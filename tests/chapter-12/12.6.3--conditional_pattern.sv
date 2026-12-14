// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module case_tb ();

  typedef union tagged {
    struct {
      bit [3:0] val1, val2;
    } a;
    struct {
      bit [7:0] val1, val2;
    } b;
    struct {
      bit [15:0] val1, val2;
    } c;
  } u;

  u tmp;

  bit [3:0] val;

  initial begin
    val = tmp matches tagged a '{4'b01zx, .v} ? 1 : 2;
//            ^^^^^^^ keyword.control.matches.sv
//                    ^^^^^^ keyword.other.tagged.sv
//                           ^ variable.other.enummember.sv
//                             ^^^^^^^^^^^^^^ meta.pattern.sv
//                                            ^ keyword.operator.ternary.sv
//                                                ^ punctuation.separator.colon.sv
  end
endmodule
