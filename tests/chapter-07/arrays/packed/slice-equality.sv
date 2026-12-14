// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

bit [7:0] arr_a;
bit [7:0] arr_b;

initial begin
  arr_a = 8'hf0;
  arr_b = 8'h0f;
  $display(":assert: (('%h' == 'f0') and ('%h' == '0f'))", arr_a, arr_b);

  $display(":assert: (%d == 1)", (arr_a[7:4] == arr_b[3:0]));
//                                     ^^^^^ meta.dimension.sv
//                                                   ^^^^^ meta.dimension.sv
  $display(":assert: (%d == 0)", (arr_a[7:4] != arr_b[3:0]));
end

endmodule
