// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top(input logic a);

  initial assume (a != 0);
//^^^^^^^ keyword.control.initial.sv
//        ^^^^^^ keyword.control.assume.sv
//                ^ variable.other.sv
//                  ^^ keyword.operator.comparison.sv
//                     ^ constant.numeric.integer.sv

endmodule
