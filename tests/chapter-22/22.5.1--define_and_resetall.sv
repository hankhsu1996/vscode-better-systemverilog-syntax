// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

`define SOMESTRING "somestring"
//<------ keyword.control.define.sv
//      ^^^^^^^^^^ entity.name.function.preprocessor.sv
//                 ^^^^^^^^^^^^ string.quoted.double.sv
`resetall
//<------ keyword.control.resetall.sv

module top ();
initial begin
         $display(":assert:('%s' == '%s')", `SOMESTRING, "somestring");
//                                          ^^^^^^^^^^^ entity.name.function.preprocessor.sv
end
endmodule
