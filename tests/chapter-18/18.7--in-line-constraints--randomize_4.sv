// SYNTAX TEST "source-text.sv"
//
// Original source code by The SymbiFlow Authors under ISC License.
// Modifications by Shou-Li Hsu under MIT License.
// For full license information, see LICENSE file in the project root.
//
// vscode-tmgrammar-test annotations added by Shou-Li Hsu


/*
:name: in-line_constraints--randomize_4
:description: in-line constraints test - randomize()
:tags: uvm-random uvm
*/

import uvm_pkg::*;
`include "uvm_macros.svh"

class credit;
    rand int amount;
endclass

function int grant(credit c, int limit);
    grant = c.randomize() with (amount) { amount != 0; amount <= limit; };
//                        ^^^^ keyword.other.with.sv
//                             ^ punctuation.section.group.begin.sv
//                              ^^^^^^ variable.other.sv
//                                    ^ punctuation.section.group.end.sv
//                                      ^ punctuation.section.braces.begin.sv
//                                                                      ^ punctuation.section.braces.end.sv
endfunction

class env extends uvm_env;

  credit c = new;
  int limit;

  function new(string name, uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    begin
      limit = 25;
      grant(c, limit);
      if(c.amount != 0 && c.amount <= limit) begin
        `uvm_info("RESULT", $sformatf("c.amount = %0d limit = %0d SUCCESS", c.amount, limit), UVM_LOW);
      end else begin
        `uvm_error("RESULT", $sformatf("c.amount = %0d limit = %0d FAILED", c.amount, limit));
      end
    end
    phase.drop_objection(this);
  endtask: run_phase

endclass

module top;

  env environment;

  initial begin
    environment = new("env");
    run_test();
  end

endmodule
