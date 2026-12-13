// SYNTAX TEST "source-text.sv"
//
// Original source code by The SymbiFlow Authors under ISC License.
// Modifications by Shou-Li Hsu under MIT License.
// For full license information, see LICENSE file in the project root.
//
// vscode-tmgrammar-test annotations added by Shou-Li Hsu


/*
:name: local_scope_resolution_1
:description: local:: scope resolution test
:tags: uvm-random uvm
*/

import uvm_pkg::*;
`include "uvm_macros.svh"

class fifo_fill;
    rand int level;
endclass

function int refill(fifo_fill f, int level);
    refill = f.randomize() with { level < 32; level >= local::level + 4; };
//                                                     ^^^^^ entity.name.namespace.sv
endfunction

class env extends uvm_env;

  fifo_fill f = new;
  int level;

  function new(string name, uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    begin
      level = 7;
      refill(f, level);
      if(f.level >= level + 4) begin
        `uvm_info("RESULT", $sformatf("f.level = %0d level = %0d SUCCESS", f.level, level), UVM_LOW);
      end else begin
        `uvm_error("RESULT", $sformatf("f.level = %0d level = %0d FAILED", f.level, level));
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
