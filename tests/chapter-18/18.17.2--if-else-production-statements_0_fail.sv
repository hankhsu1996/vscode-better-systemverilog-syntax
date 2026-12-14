// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. Switch variable not declared.
function int F();
    int x;
    randsequence( main )
      main : first;
      first : { if(switch ) x = 10; else x = 5; };
//              ^^ keyword.control.if.sv
//                 ^^^^^^ variable.other.sv
//                                ^ punctuation.terminator.semicolon.sv
//                                  ^^^^ keyword.control.else.sv
    endsequence
    return x;
endfunction
