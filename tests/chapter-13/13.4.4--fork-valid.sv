// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

function int fun(int val);
  fork
//^^^^ keyword.control.fork.sv
    $display("abc");
    $display("def");
  join_none
//^^^^^^^^^ keyword.control.join_none.sv
  return val + 2;
endfunction

initial
  $display("$d", fun(2));

endmodule
