// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

function int F();
    int a;
    randcase
//  ^^^^^^^^ keyword.control.randcase.sv
        0 : a = 5;
        1 : a = 10;
    endcase
//  ^^^^^^^ keyword.control.endcase.sv
    return a;
endfunction

module top;
   int x;
   initial begin
      x = F();
      $display(":assert: (10 == %d)", x);
   end
endmodule
