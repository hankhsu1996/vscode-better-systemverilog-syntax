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

  initial casez (tmp) matches
//        ^^^^^ keyword.control.casez.sv
//                    ^^^^^^^ keyword.control.matches.sv
    tagged a '{.v, 4'bzz0?} : $display("a %d", v);
//  ^^^^^^ keyword.other.tagged.sv
//         ^ variable.other.enummember.sv
//           ^^^^^^^^^^^^^^ meta.pattern.sv
    tagged a '{.v1, .v2} : $display("a %d %d", v1, v2);
    tagged b '{.v1, .v2} : $display("b %d %d", v1, v2);
    tagged c '{4'hz00?, .v} : $display("c %d", v);
  endcase
endmodule
