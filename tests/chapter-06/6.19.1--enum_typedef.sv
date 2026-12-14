// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  typedef enum {a, b, c} e;
//^^^^^^^ keyword.control.typedef.sv
//        ^^^^ storage.type.enum.sv
//             ^^^^^^^^^ meta.enum.sv
//                       ^ entity.name.type.sv
  e val;
//^ entity.name.type.sv
//  ^^^ variable.other.sv
endmodule
