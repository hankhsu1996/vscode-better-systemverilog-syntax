// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top(input clk);

  global clocking ck1 @(posedge clk); endclocking
//^^^^^^ storage.modifier.global.sv
//       ^^^^^^^^ storage.type.clocking.sv
//                                    ^^^^^^^^^^^ storage.type.clocking.sv

endmodule
