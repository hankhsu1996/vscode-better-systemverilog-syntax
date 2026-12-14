// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module class_tb ();
  class test_cls #(parameter a = 12);
//               ^^^^^^^^^^^^^^^^^^^ meta.parameter-port-list.sv
//               ^ punctuation.definition.parameter-port-list.sv
//                ^ punctuation.section.group.begin.sv
//                 ^^^^^^^^^ storage.modifier.parameter.sv
//                           ^ variable.other.constant.sv
//                             ^ keyword.operator.assignment.sv
//                               ^^ constant.numeric.integer.sv
//                                 ^ punctuation.section.group.end.sv
  endclass


  test_cls #(34) test_obj;
//^^^^^^^^ entity.name.type.sv
//         ^ punctuation.definition.parameter-assignment-or-delay.sv
//          ^ punctuation.section.group.begin.sv
//           ^^ constant.numeric.integer.sv
//             ^ punctuation.section.group.end.sv
//               ^^^^^^^^ variable.other.sv

  initial begin
    test_obj = new;
//             ^^^ entity.name.function.sv
    $display(":assert:(%d == 34)", test_obj.a);
  end
endmodule
