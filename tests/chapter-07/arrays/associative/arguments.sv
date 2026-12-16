// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

string arraya[int];

task fun (string arrayb[int]);
//        ^^^^^^ storage.type.built-in.sv
//               ^^^^^^ variable.other.sv
//                     ^^^^^ meta.dimension.sv
//                      ^^^ storage.type.built-in.sv
  arrayb[ 1 ] = "d";
  $display(":assert: (('%s' == 'a') and ('%s' == 'd') and ('%s' == 'c'))",
    arrayb[0], arrayb[1], arrayb[2]);
endtask

initial begin
  arraya[ 0 ] = "a";
  arraya[ 1 ] = "b";
  arraya[ 2 ] = "c";

  $display(":assert: (('%s' == 'a') and ('%s' == 'b') and ('%s' == 'c'))",
    arraya[0], arraya[1], arraya[2]);

  fun(arraya);

  $display(":assert: (('%s' == 'a') and ('%s' == 'b') and ('%s' == 'c'))",
    arraya[0], arraya[1], arraya[2]);
end

endmodule
