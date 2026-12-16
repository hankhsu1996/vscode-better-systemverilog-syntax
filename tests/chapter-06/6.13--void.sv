// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  function void fun();
//         ^^^^ storage.type.built-in.sv
    $display(":assert:(True)");
  endfunction

  initial
    fun();
endmodule
