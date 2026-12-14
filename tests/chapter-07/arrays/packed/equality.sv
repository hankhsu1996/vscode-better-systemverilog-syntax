// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

bit [7:0] arr_a;
bit [7:0] arr_b;

initial begin
  arr_a = 8'hff;
  arr_b = 8'hff;
  $display(":assert: (('%h' == 'ff') and ('%h' == 'ff'))", arr_a, arr_b);

  $display(":assert: (%d == 1)", (arr_a == arr_b));
//                                      ^^ keyword.operator.comparison.sv
  $display(":assert: (%d == 0)", (arr_a != arr_b));
//                                      ^^ keyword.operator.comparison.sv
end

endmodule
