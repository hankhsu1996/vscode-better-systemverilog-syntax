// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

logic a = 1;

  initial assert (a != 0);
//^^^^^^^ keyword.control.initial.sv
//        ^^^^^^ keyword.control.assert.sv

endmodule
