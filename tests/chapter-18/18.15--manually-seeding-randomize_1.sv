// SYNTAX TEST "source-text.sv"
//
// Original source code by The SymbiFlow Authors under ISC License.
// Modifications by Shou-Li Hsu under MIT License.
// For full license information, see LICENSE file in the project root.
//
// vscode-tmgrammar-test annotations added by Shou-Li Hsu


/*
:name: manually_seeding_randomize_1
:description: manually seeding randomize test
:tags: uvm-random uvm
*/

import uvm_pkg::*;
`include "uvm_macros.svh"

class lfsr_cfg;
    rand bit [7:0] taps;
    function new (int unsigned first);
        this.srandom(first + 1);
//           ^^^^^^^ entity.name.function.sv
    endfunction
endclass

class env extends uvm_env;
  lfsr_cfg cfg = new(41);
  bit [7:0] first_taps;

  function new(string name, uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    begin
      cfg.randomize();
      first_taps = cfg.taps;
      cfg.srandom(42);
//        ^^^^^^^ entity.name.function.sv
      cfg.randomize();

      if(cfg.taps == first_taps) begin
        `uvm_info("RESULT", $sformatf("cfg.taps = %0d first_taps = %0d SUCCESS", cfg.taps, first_taps), UVM_LOW);
      end else begin
        `uvm_error("RESULT", $sformatf("cfg.taps = %0d first_taps = %0d FAILED", cfg.taps, first_taps));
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
