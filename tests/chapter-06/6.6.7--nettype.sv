// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  nettype real real_net;
//^^^^^^^ keyword.control.nettype.sv
//        ^^^^ entity.name.type.sv
//             ^^^^^^^^ entity.name.type.sv
endmodule
