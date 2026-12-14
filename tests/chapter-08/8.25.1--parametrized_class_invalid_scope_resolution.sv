// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. Parametrized class invalid scope resolution.
module class_tb ();

  class par_cls #(int a = 25);
//              ^^^^^^^^^^^^^ meta.parameter-port-list.sv
    parameter int b = 23;
  endclass

  par_cls #(15) inst;
//        ^ punctuation.definition.parameter-assignment-or-delay.sv
//          ^^ constant.numeric.integer.sv

  initial begin
    inst = new;

    $display(par_cls::b);
//           ^^^^^^^ entity.name.namespace.sv
//                  ^^ punctuation.separator.scope-resolution.sv
//                    ^ variable.other.sv
  end
endmodule
