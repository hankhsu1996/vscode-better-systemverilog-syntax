// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

bit [7:0] arr;

initial begin
  arr = 8'h00;
  $display(":assert: ('%h' == '00')", arr);

  arr = 8'hde;
  $display(":assert: ('%h' == 'de')", arr);

  arr = 8'had;
  $display(":assert: ('%h' == 'ad')", arr);
end

endmodule
