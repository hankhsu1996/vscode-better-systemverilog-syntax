// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

  function automatic int add(int val);
//^^^^^^^^ storage.type.function.sv
//         ^^^^^^^^^ storage.modifier.automatic.sv
    int a = 0;
    a = a + val;
    return a;
  endfunction

initial
  begin
    $display(":assert: (%d == 5)", add(5));
    $display(":assert: (%d == 5)", add(5));
    $display(":assert: (%d == 5)", add(5));
    $display(":assert: (%d == 5)", add(5));
  end

endmodule
