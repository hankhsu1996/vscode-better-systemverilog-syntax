// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

struct {
  bit [3:0] lo;
  bit [3:0] hi;
} p1;

initial begin
  p1.lo = 4'h5;
  p1.hi = 4'ha;
  $display(":assert: (('%h' == 'a') and ('%h' == '5'))", p1.hi, p1.lo);
end

endmodule
