// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

function int F();
    int x;
    int switch = 1;
    randsequence( main )
      main : first;
      first : if(switch) second else third;
//            ^^ keyword.control.if.sv
//               ^^^^^^ variable.other.sv
//                       ^^^^^^ variable.other.sv - meta.rs-if-else.sv
//                              ^^^^ keyword.control.else.sv
//                                   ^^^^^ variable.other.sv
//                                        ^ punctuation.terminator.semicolon.sv
      second : { x = 10; };
//    ^^^^^^ variable.other.sv
//           ^ punctuation.separator.colon.sv
      third : { x = 5; };
    endsequence
    return x;
endfunction

module top;
   int x;
   initial begin
      x = F();
      $display(":assert: (10 == %d)", x);
   end
endmodule
