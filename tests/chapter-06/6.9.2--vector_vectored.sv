// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  tri1 vectored [15:0] a;
//^^^^ storage.type.built-in.sv
//     ^^^^^^^^ storage.modifier.vectored.sv
endmodule
