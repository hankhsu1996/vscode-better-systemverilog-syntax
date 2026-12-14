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

  initial casex (tmp) matches
//        ^^^^^ keyword.control.casex.sv
//                    ^^^^^^^ keyword.control.matches.sv
    tagged a '{.v, 4'b00?x} : $display("a %d", v);
//  ^^^^^^ keyword.other.tagged.sv
//         ^ variable.other.enummember.sv
//           ^^^^^^^^^^^^^^ meta.pattern.sv
    tagged a '{.v1, .v2} : $display("a %d %d", v1, v2);
    tagged b '{.v1, .v2} : $display("b %d %d", v1, v2);
    tagged c '{4'h??0x, .v} : $display("c %d", v);
  endcase
endmodule
