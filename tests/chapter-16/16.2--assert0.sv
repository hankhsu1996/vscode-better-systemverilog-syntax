// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

logic a = 1;

  assert #0 (a != 0);
//^^^^^^ keyword.control.assert.sv
//       ^ punctuation.definition.delay.sv
//        ^ constant.numeric.integer.sv

endmodule
