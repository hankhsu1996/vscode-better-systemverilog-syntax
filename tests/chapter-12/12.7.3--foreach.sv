// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module foreach_tb ();
  string test [4] = '{"111", "222", "333", "444"};
  initial begin
    foreach(test[i])
//  ^^^^^^^^^^^^^^^^ meta.loop-statement.sv
//  ^^^^^^^ keyword.control.foreach.sv
//          ^^^^ variable.other.sv
//              ^^^ meta.dimension.sv
    $display(i, test[i]);
  end
endmodule
