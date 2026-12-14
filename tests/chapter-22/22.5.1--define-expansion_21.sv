// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. Text specified for macro text shall not be split across string literals.
`define first_half "start of string
  module top ();
//^^^^^^ storage.type.module.sv - meta.macro-definition.sv string.quoted.double.sv
initial $display(`first_half end of string");
  endmodule
//^^^^^^^^^ storage.type.module.sv - string.quoted.double.sv
