// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  localparam [10:0] p = 1 << 5;
//^^^^^^^^^^ storage.modifier.localparam.sv
//           ^^^^^^ meta.dimension.sv
//                  ^ variable.other.constant.sv
  localparam logic [10:0] q = 1 << 5;
//^^^^^^^^^^ storage.modifier.localparam.sv
//           ^^^^^ storage.type.built-in.sv
//                 ^^^^^^ meta.dimension.sv
//                        ^ variable.other.constant.sv
endmodule
