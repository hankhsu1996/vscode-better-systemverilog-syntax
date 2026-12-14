// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  class test_cls;
    int a;
    task test_method(int val);
      $display("test_method");
      a += val;
    endtask
  endclass

// For simplicity, we don't treat the variable as a constant in the syntax highlight. It is just a regular variable.

  const test_cls test_obj = new;
//^^^^^ storage.modifier.const.sv
//      ^^^^^^^^ entity.name.type.sv
//               ^^^^^^^^ variable.other.sv
//                        ^ keyword.operator.assignment.sv
//                          ^^^ entity.name.function.sv
endmodule
