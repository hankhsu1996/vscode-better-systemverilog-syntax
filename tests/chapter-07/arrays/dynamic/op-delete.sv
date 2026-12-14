// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

bit [7:0] arr[];

initial begin
  arr = new [ 16 ];
//      ^^^ entity.name.function.sv
//          ^ punctuation.section.brackets.begin.sv
//            ^^ constant.numeric.integer.sv
//               ^ punctuation.section.brackets.end.sv
  $display(":assert: (%d == 16)", arr.size);
  arr.delete;
//    ^^^^^^ entity.name.function.sv
  $display(":assert: (%d == 0)", arr.size);
end

endmodule
