// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

`include "dummy_include.sv" // comments after `include are perfectly legal
//<------- keyword.control.include.sv
//       ^^^^^^^^^^^^^^^^^^ string.quoted.double.sv
//                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ comment.line.sv
module top ();
endmodule
