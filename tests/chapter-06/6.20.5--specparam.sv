// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  specparam delay = 50;
//^^^^^^^^^ storage.modifier.specparam.sv
//          ^^^^^ variable.other.constant.sv
//                ^ keyword.operator.assignment.sv
//                  ^^ constant.numeric.integer.sv
endmodule
