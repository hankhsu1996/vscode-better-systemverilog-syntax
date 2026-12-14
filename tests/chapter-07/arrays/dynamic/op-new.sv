// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

bit [7:0] arr[];

initial begin
  arr = new [ 4 ];
//      ^^^ entity.name.function.sv
//          ^ punctuation.section.brackets.begin.sv
//            ^ constant.numeric.integer.sv
//              ^ punctuation.section.brackets.end.sv
  arr[ 0 ] = 5;
  arr[ 1 ] = 6;
  arr[ 2 ] = 7;
  arr[ 3 ] = 8;
  $display(":assert: ((%d == 5) and (%d == 6) and (%d == 7) and (%d == 8))",
    arr[ 0 ], arr[ 1 ], arr[ 2 ], arr[ 3 ]);
end

endmodule
