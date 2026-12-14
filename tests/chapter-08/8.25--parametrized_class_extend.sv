// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module class_tb ();
  class base_cls #(int b = 20);
//               ^^^^^^^^^^^^^ meta.parameter-port-list.sv
    int a;
  endclass

  class ext_cls #(int e = 25) extends base_cls #(5);
//              ^^^^^^^^^^^^^ meta.parameter-port-list.sv
//                                             ^ punctuation.definition.parameter-assignment-or-delay.sv
//                                              ^ punctuation.section.group.begin.sv
//                                               ^ constant.numeric.integer.sv
//                                                ^ punctuation.section.group.end.sv
    int c;
  endclass

  ext_cls #(15) inst;
//        ^ punctuation.definition.parameter-assignment-or-delay.sv
//          ^^ constant.numeric.integer.sv


  initial begin
    inst = new;
  end
endmodule
