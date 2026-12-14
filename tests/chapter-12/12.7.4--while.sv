// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module while_tb ();
  string test [4] = '{"111", "222", "333", "444"};
  initial begin
    int i = 0;
    while(test[i] != "222")begin
//  ^^^^^^^^^^^^^^^^^^^^^^^ meta.loop-statement.sv
//  ^^^^^ keyword.control.while.sv
//        ^^^^ variable.other.sv
//            ^^^ meta.dimension.sv
//                ^^ keyword.operator.comparison.sv
//                   ^^^^^ string.quoted.double.sv
      $display(i, test[i]);
      i++;
    end
  end
endmodule
