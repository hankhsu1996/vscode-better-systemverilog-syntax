// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// The '->' operator is used in both binary operators and event triggers.
// We don't need to verify the correctness of the operator types in this context.

module inner();
  initial
    -> top.e;
//  ^^ punctuation.definition.event-trigger.sv
//     ^^^ variable.other.sv
//        ^ punctuation.accessor.dot.sv
//         ^ variable.other.sv
//          ^ punctuation.terminator.semicolon.sv
endmodule

module top();

event e;

initial begin
  // Normal trigger
  -> e;
//^^ punctuation.definition.event-trigger.sv
  // Nonblocking trigger
  ->> e;
//^^^ punctuation.definition.event-trigger.sv
end

endmodule

class foo;

  event e;

  task wait_e();
    ->e;
//  ^^ punctuation.definition.event-trigger.sv
//    ^ variable.other.sv
  endtask;

endclass

