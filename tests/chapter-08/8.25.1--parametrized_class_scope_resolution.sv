// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module class_tb ();

  class par_cls #(int a = 25);
    parameter int b = 23;
  endclass

  par_cls #(15) inst;

  initial begin
    inst = new;

    $display(par_cls#()::b);
//           ^^^^^^^ entity.name.type.sv
//                  ^ punctuation.definition.parameter-assignment-or-delay.sv
//                   ^ punctuation.section.group.begin.sv
//                    ^ punctuation.section.group.end.sv
//                     ^^ punctuation.separator.scope-resolution.sv
//                       ^ variable.other.sv
  end
endmodule
