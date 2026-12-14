// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module inner();
  initial
    ->> top.e;
//  ^^^ punctuation.definition.event-trigger.sv
endmodule

module top();

event e;

initial begin
  // Nonblocking trigger
  ->> e;
//^^^ punctuation.definition.event-trigger.sv
end

endmodule

class foo;

  event e;

  task wait_e();
    ->> e;
//  ^^^ punctuation.definition.event-trigger.sv
  endtask;

endclass

