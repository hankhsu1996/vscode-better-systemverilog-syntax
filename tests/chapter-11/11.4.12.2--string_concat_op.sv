// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

string str;

initial begin
  str = {"Hello", "_", "World", "!"};
//      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.concatenation.sv
//       ^^^^^^^ string.quoted.double.sv
//              ^ punctuation.separator.comma.sv
//                ^^^ string.quoted.double.sv
//                   ^ punctuation.separator.comma.sv
//                     ^^^^^^^ string.quoted.double.sv
//                            ^ punctuation.separator.comma.sv
//                              ^^^ string.quoted.double.sv
  $display(":assert:('%s' == 'Hello_World!')", str);
end

endmodule
