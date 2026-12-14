// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

  function static int add(int val);
//         ^^^^^^ storage.modifier.static.sv
    int a = 0;
    a = a + val;
    return a;
  endfunction

initial
  begin
    $display(":assert: (%d == 5)", add(5));
    $display(":assert: (%d == 10)", add(5));
    $display(":assert: (%d == 15)", add(5));
    $display(":assert: (%d == 20)", add(5));
  end

endmodule
