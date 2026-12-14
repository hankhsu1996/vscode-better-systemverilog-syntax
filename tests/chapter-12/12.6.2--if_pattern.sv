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

  initial if (tmp matches tagged a '{4'b01zx, .v})
//        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.conditional-statement.sv
//        ^^ keyword.control.if.sv
//                ^^^^^^^ keyword.control.matches.sv
//                        ^^^^^^ keyword.other.tagged.sv
//                               ^ variable.other.enummember.sv
//                                 ^^^^^^^^^^^^^^ meta.pattern.sv
    $display("a %d", v);


endmodule
