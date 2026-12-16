// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Note: there is the same '->' operator in binary operator and event control.
// We don't care about the difference here.

module block_tb ();
  event ev;
//^^^^^ storage.type.built-in.sv
  reg [3:0] a = 0;
  initial fork
    begin
      a = 'h3;
      #20;
//    ^ punctuation.definition.delay.sv
//     ^^ constant.numeric.integer.sv
      ->ev;
//    ^^ punctuation.definition.event-trigger.sv
    end
    begin
      @ev
//    ^ punctuation.definition.event.sv
//     ^^ variable.other.sv
      a = 'h4;
    end
  join
endmodule
