// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  typedef logic logic_t;
//^^^^^^^ keyword.control.typedef.sv
//        ^^^^^ storage.type.built-in.sv
//              ^^^^^^^ entity.name.type.sv
  logic_t a;
//^^^^^^^ entity.name.type.sv
//        ^ variable.other.sv
//         ^ punctuation.terminator.semicolon.sv
endmodule

