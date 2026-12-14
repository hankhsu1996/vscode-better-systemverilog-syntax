// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

int a = 12;
int b = 5;
int c;

initial begin
  c = (a > b) ? 11 : 13;
//    ^^^^^^^ meta.parenthesis.sv
//       ^ keyword.operator.relational.sv
//            ^ keyword.operator.ternary.sv
//                 ^ punctuation.separator.colon.sv
  $display(":assert: (11 == %d)", c);
end

endmodule
