// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

function int F();
    int x;
    randsequence( main )
        main : first := 1 | second := 0;
//             ^^^^^ variable.other.sv
//                   ^^ keyword.operator.assignment.sv
//                      ^ constant.numeric.integer.sv
//                        ^ punctuation.separator.bar.sv
//                          ^^^^^^ variable.other.sv
//                                 ^^ keyword.operator.assignment.sv
//                                    ^ constant.numeric.integer.sv
        first : { x = 2; };
        second : { x = -2; };
    endsequence
    return x;
endfunction

module top;
   int x;
   initial begin
      x = F();
      $display(":assert: (2 == %d)", x);
   end
endmodule
