// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module jump_tb ();
  initial begin
    for (int i = 0; i < 256; i++)begin
      if(i < 255)
        continue;
//      ^^^^^^^^ keyword.control.continue.sv
      $display(":assert:(%d == 255)", i);
    end

  end
endmodule
