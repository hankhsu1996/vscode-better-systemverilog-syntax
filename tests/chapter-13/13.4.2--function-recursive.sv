// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

  function automatic int factorial(int val);
//^^^^^^^^ storage.type.function.sv
//         ^^^^^^^^^ storage.modifier.automatic.sv
    if(val == 0) return 1;
    return factorial(val-1) * val;
//         ^^^^^^^^^ entity.name.function.sv
  endfunction

initial
  begin
    $display(":assert: (%d == 1)", factorial(0));
    $display(":assert: (%d == 1)", factorial(1));
    $display(":assert: (%d == 2)", factorial(2));
    $display(":assert: (%d == 120)", factorial(5));
    $display(":assert: (%d == 39916800)", factorial(11));
  end
endmodule
