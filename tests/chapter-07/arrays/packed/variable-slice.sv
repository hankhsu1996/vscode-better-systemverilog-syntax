// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

bit [7:0] arr_a;
bit [7:0] arr_b;

parameter integer c = 3;

initial begin
  arr_a = 8'hff;
  arr_b = 8'h00;
  $display(":assert: (('%h' == 'ff') and ('%h' == '00'))", arr_a, arr_b);

  arr_b[4+:c] = arr_a[1+:c];
//     ^^^^^^ meta.dimension.sv
//      ^ constant.numeric.integer.sv
//       ^^ punctuation.separator.pluscolon.sv
//         ^ variable.other.sv
//                   ^^^^^^ meta.dimension.sv
//                    ^ constant.numeric.integer.sv
//                     ^^ punctuation.separator.pluscolon.sv
//                       ^ variable.other.sv
  $display(":assert: ('%b' == '01110000')", arr_b);
end

endmodule
