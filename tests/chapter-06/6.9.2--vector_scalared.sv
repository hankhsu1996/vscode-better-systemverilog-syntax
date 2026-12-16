// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  tri1 scalared [15:0] a = 0;
//^^^^ storage.type.built-in.sv
//     ^^^^^^^^ storage.modifier.scalared.sv
endmodule
