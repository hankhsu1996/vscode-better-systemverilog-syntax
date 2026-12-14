// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

`define append(f) f``_master
//                 ^^ keyword.operator.macro-concatenation.sv
module top ();
initial $display(`append(clock));
endmodule
