// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top(input clk);

  clocking ck1 @(posedge clk);
//^^^^^^^^ storage.type.clocking.sv
    default input #10ns output #5ns;
  endclocking
//^^^^^^^^^^^ storage.type.clocking.sv

endmodule
