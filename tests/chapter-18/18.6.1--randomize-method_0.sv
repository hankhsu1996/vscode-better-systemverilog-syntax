// SYNTAX TEST "source-text.sv"
//
// Original source code by The SymbiFlow Authors under ISC License.
// Modifications by Shou-Li Hsu under MIT License.
// For full license information, see LICENSE file in the project root.
//
// vscode-tmgrammar-test annotations added by Shou-Li Hsu


/*
:name: randomize_method_0
:description: randomize() method test
:tags: uvm-random uvm
*/

import uvm_pkg::*;
`include "uvm_macros.svh"

class pkt_len;
    rand int unsigned bytes;
    constraint short_c { bytes inside {[64:128]}; }
endclass

class env extends uvm_env;

  pkt_len obj = new;

  function new(string name, uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    begin
      int ok = obj.randomize();
//                 ^^^^^^^^^ entity.name.function.sv
      if(ok != 0) begin
        `uvm_info("RESULT", $sformatf("obj.bytes = %0d SUCCESS", obj.bytes), UVM_LOW);
      end else begin
        `uvm_error("RESULT", $sformatf("obj.bytes = %0d FAILED", obj.bytes));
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
