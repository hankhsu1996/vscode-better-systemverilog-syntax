// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

`timescale 1 ms / 1 us

module top();

initial
  $printtimescale;
//^^^^^^^^^^^^^^^ entity.name.function.sv

endmodule
