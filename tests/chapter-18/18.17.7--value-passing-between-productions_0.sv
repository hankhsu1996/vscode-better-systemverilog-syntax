// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

function int F();
    int x;
    randsequence( main )
      main : first second third;
//           ^^^^^ variable.other.sv
//                 ^^^^^^ variable.other.sv
//                        ^^^^^ variable.other.sv
      first : add(10);
//    ^^^^^ variable.other.sv
//            ^^^ entity.name.function.sv
      second : add(5);
      third : add(2);
      void add(int y) : { x = x + y; };
//    ^^^^ storage.type.built-in.sv
//         ^^^ entity.name.function.sv
    endsequence
    return x;
endfunction

module top;
   int x;
   initial begin
      x = F();
      $display(":assert: (17 == %d)", x);
   end
endmodule
