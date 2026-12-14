// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module jump_tb ();
  function void fun(input int a);
    $display("a");
    if(a == 21)
      return;
//    ^^^^^^ keyword.control.return.sv
    $display(a);
    return;
  endfunction
  initial begin
    for (int i = 0; i < 256; i++)begin
      fun(i);
    end
  end
endmodule
