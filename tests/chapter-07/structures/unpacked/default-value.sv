// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

parameter c = 4'h5;

struct {
  bit [3:0] lo = c;
//             ^ keyword.operator.assignment.sv
//               ^ variable.other.constant.sv
  bit [3:0] hi;
} p1;

initial begin
  p1.hi = 4'ha;
  $display(":assert: (('%h' == 'a') and ('%h' == '5'))", p1.hi, p1.lo);
end

endmodule
