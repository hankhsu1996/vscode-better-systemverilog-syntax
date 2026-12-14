// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

string str;

initial begin
  str = {4{"test"}};
//      ^^^^^^^^^^^ meta.concatenation.sv
//       ^ constant.numeric.integer.sv
//        ^^^^^^^^ meta.concatenation.sv meta.concatenation.sv
//         ^^^^^^ string.quoted.double.sv
  $display(":assert:('%s' == 'testtesttesttest')", str);
end

endmodule
