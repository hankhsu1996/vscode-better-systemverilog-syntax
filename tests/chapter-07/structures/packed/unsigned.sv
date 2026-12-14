// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

struct packed unsigned {
//            ^^^^^^^^ storage.modifier.unsigned.sv
  bit [3:0] lo;
  bit [3:0] hi;
} p1;

initial begin
  p1 = 8'd200;
  $display(":assert: ('%h' == 'c8')", p1);
  $display(":assert: (%d == 200)", p1);
end

endmodule
