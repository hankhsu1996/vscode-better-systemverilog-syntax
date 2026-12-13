// SYNTAX TEST "source-text.sv"
//
// Original source code by The SymbiFlow Authors under ISC License.
// Modifications by Shou-Li Hsu under MIT License.
// For full license information, see LICENSE file in the project root.
//
// vscode-tmgrammar-test annotations added by Shou-Li Hsu


/*
:name: in-line_constraints--randomize_2
:description: in-line constraints test - randomize()
:tags: uvm-random uvm
*/

import uvm_pkg::*;
`include "uvm_macros.svh"

class slot;
    rand int start;
endclass

class planner;
    int budget, start;

    task place(int used, slot s, int start);
        bit ok;
        /* start below is the member of slot, not the argument or the member of planner */
        ok = s.randomize() with {start + used <= budget; start >= 0;};
//                         ^^^^ keyword.other.with.sv
    endtask
endclass

class env extends uvm_env;

  slot s = new;
  planner p = new;
  int used;

  function new(string name, uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    begin
      p.start = -8;
      p.budget = 30;
      used = 12;
      p.place(used, s, -8);
      if(s.start >= 0 && s.start + used <= p.budget) begin
        `uvm_info("RESULT", $sformatf("s.start = %0d p.start = %0d p.budget = %0d SUCCESS", s.start, p.start, p.budget), UVM_LOW);
      end else begin
        `uvm_error("RESULT", $sformatf("s.start = %0d p.start = %0d p.budget = %0d FAILED", s.start, p.start, p.budget));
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
