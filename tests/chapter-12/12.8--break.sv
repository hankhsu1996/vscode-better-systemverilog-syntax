// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module jump_tb ();
  initial begin
    int i;
    for (i = 0; i < 256; i++)begin
      if(i > 100)
        break;
//      ^^^^^ keyword.control.break.sv
    end
    $display(":assert:(%d == 101)", i);
  end
endmodule
