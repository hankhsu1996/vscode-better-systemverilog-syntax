// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module inner();
  initial
    @top.e;
//  ^ punctuation.definition.event.sv
//   ^^^ variable.other.sv
//      ^ punctuation.accessor.dot.sv
//       ^ variable.other.sv
//        ^ punctuation.terminator.semicolon.sv
endmodule


module top();

event e;

initial begin
  @ e;
//^ punctuation.definition.event.sv
//  ^ variable.other.sv
end

endmodule

class foo;

  event e;

  task wait_e();
    @e;
//  ^ punctuation.definition.event.sv
//   ^ variable.other.sv
  endtask;

endclass

