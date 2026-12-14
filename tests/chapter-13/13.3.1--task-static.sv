// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

  task static mytask(int test);
//^^^^ storage.type.task.sv
//     ^^^^^^ storage.modifier.static.sv
//            ^^^^^^ entity.name.function.sv
    int a = 0;
    a++;
    if (test)
      $display(":assert:(%d != 1)", a);
    else
      $display(":assert:(%d == 1)", a);
  endtask

initial
  begin
    mytask(0);
    mytask(1);
    mytask(1);
    mytask(1);
  end

endmodule
