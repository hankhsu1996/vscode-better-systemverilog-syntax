// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module jump_tb ();
  function int fun(input int a);
    return a * 3;
//  ^^^^^^ keyword.control.return.sv
  endfunction
  initial begin
    for (int i = 0; i < 256; i++)begin
      $display(fun(i));
    end
  end
endmodule
