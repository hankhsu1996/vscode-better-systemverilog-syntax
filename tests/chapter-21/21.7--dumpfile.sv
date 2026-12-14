// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

integer i;

initial begin
  $dumpfile("out.vcd");
//^^^^^^^^^ entity.name.function.sv
//          ^^^^^^^^^ string.quoted.double.sv
  $dumpvars;
//^^^^^^^^^ entity.name.function.sv
  $dumplimit(1024*1024);
//^^^^^^^^^^ entity.name.function.sv
//           ^^^^ constant.numeric.integer.sv
//                ^^^^ constant.numeric.integer.sv

  i = 1;
  #100 i = 2;
  #200 $dumpoff;
//     ^^^^^^^^ entity.name.function.sv
  i = 3;
  #800 $dumpon;
//     ^^^^^^^ entity.name.function.sv
  i = 4;
  #100 $dumpflush;
//     ^^^^^^^^^^ entity.name.function.sv
  i = 5;
  #300 $dumpall;
//     ^^^^^^^^ entity.name.function.sv
  i = 6;
end

endmodule
