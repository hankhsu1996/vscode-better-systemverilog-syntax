// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

  initial begin
    $display("newline \n");
//           ^^^^^^^^^^^^ string.quoted.double.sv
//                    ^^ constant.character.escape.sv
    $display("tab \t");
//           ^^^^^^^^ string.quoted.double.sv
//                ^^ constant.character.escape.sv
    $display("backslash \\");
//           ^^^^^^^^^^^^^^ string.quoted.double.sv
//                      ^^ constant.character.escape.sv
    $display("quote \"");
//           ^^^^^^^^^^ string.quoted.double.sv
//                  ^^ constant.character.escape.sv
    $display("vertical tab \v");
//           ^^^^^^^^^^^^^^^^^ string.quoted.double.sv
//                         ^^ constant.character.escape.sv
    $display("form feed \f");
//           ^^^^^^^^^^^^^^ string.quoted.double.sv
//                      ^^ constant.character.escape.sv
    $display("bell \a");
//           ^^^^^^^^^ string.quoted.double.sv
//                 ^^ constant.character.escape.sv
    $display("octal \123");
//           ^^^^^^^^^^^^ string.quoted.double.sv
//                  ^^^^ constant.character.escape.sv
    $display("hex \x12");
//           ^^^^^^^^^^ string.quoted.double.sv
//                ^^^^ constant.character.escape.sv
  end

endmodule
