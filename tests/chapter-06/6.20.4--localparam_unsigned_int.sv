// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  localparam int unsigned q = 123;
//^^^^^^^^^^ storage.modifier.localparam.sv
//           ^^^ storage.type.built-in.sv
//               ^^^^^^^^ storage.modifier.unsigned.sv
//                        ^ variable.other.constant.sv
endmodule
