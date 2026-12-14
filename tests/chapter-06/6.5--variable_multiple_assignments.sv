// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. It shall be an error to have multiple continuous assignments.
module top();
  int v;

  assign v = 12;
//^^^^^^ keyword.control.assign.sv
  assign v = 13;
//^^^^^^ keyword.control.assign.sv
endmodule
