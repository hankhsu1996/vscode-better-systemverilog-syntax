// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. Bit selects are not permitted on vectored vector nets.
module top();
  logic vectored [15:0] a = 0;
//^^^^^ storage.type.built-in.sv
//      ^^^^^^^^ storage.modifier.vectored.sv
  assign a[1] = 1;
endmodule
