// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

integer i;
string fname = "out.vcd";

initial begin
  $dumpports(top, fname);
//^^^^^^^^^^ entity.name.function.sv
//           ^^^ variable.other.sv
//                ^^^^^ variable.other.sv
  $dumpportslimit(1024*1024, fname);
//^^^^^^^^^^^^^^^ entity.name.function.sv
//                ^^^^ constant.numeric.integer.sv
//                     ^^^^ constant.numeric.integer.sv
//                           ^^^^^ variable.other.sv

  i = 1;
  #100 i = 2;
  #200 $dumpportsoff(fname);
  i = 3;
  #800 $dumpportson(fname);
  i = 4;
  #100 $dumpportsflush(fname);
  i = 5;
  #300 $dumpportsall(fname);
  i = 6;
end

endmodule
