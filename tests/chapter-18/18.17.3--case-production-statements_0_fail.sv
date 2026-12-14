// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. Switch variable not declared.
function int F();
    int x;
    randsequence( main )
      main : case (switch)
//           ^^^^ keyword.control.case.sv
          0 : zero;
          1 : first;
          2 : second;
          default : third;
      endcase;
//    ^^^^^^^ keyword.control.endcase.sv
      zero2 : { x = 0; };
      first : { x = 10; };
      second : { x = 2; };
      third : { x = 3; };
    endsequence

    return x;
endfunction
