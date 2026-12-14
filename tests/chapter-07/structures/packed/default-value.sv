// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. Members of packed structures shall not be assigned individual default
// member values.
module top ();

// Members of unpacked structures containing a union
// as well as members of packed structures shall not be
// assigned individual default member values.

parameter c = 4'h5;

struct packed {
  bit [3:0] lo = c;
//             ^ keyword.operator.assignment.sv
//               ^ variable.other.constant.sv
  bit [3:0] hi;
} p1;

endmodule
