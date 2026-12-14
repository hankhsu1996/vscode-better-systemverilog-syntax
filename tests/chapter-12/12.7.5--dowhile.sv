// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module dowhile_tb ();
  string test [4] = '{"111", "222", "333", "444"};
  initial begin
    int i = 0;
    do begin
//  ^^ keyword.control.do.sv
      $display(i, test[i]);
      i++;
    end while(test[i] != "222");
//      ^^^^^^^^^^^^^^^^^^^^^^^ meta.loop-statement.sv
//      ^^^^^ keyword.control.while.sv

  end
endmodule
