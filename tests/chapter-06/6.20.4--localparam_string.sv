// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  localparam s1 = "foo";
  localparam string s2 = "bar";
//^^^^^^^^^^ storage.modifier.localparam.sv
//           ^^^^^^ storage.type.built-in.sv
//                  ^^ variable.other.constant.sv
endmodule
