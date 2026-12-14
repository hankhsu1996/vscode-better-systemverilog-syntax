// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. Illegal negative decimal syntax, proper one is -8'd6.
module top();
  logic  [7:0] a;

  initial begin
    a = 8'd-6;
//         ^^ - constant.numeric.decimal.sv
  end

endmodule
