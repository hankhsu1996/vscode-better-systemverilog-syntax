// SYNTAX TEST "source-text.sv"
//
// Original source code by The SymbiFlow Authors under ISC License.
// Modifications by Shou-Li Hsu under MIT License.
// For full license information, see LICENSE file in the project root.
//
// vscode-tmgrammar-test annotations added by Shou-Li Hsu


/*
:name: object_stability_1
:description: object stability test
:tags: uvm-random uvm
*/

import uvm_pkg::*;
`include "uvm_macros.svh"

class coin;
    rand bit [3:0] side;
    int unsigned flips;
    function new (int unsigned salt);
        flips = 0;
        this.srandom(salt * 3);
//           ^^^^^^^ entity.name.function.sv
    endfunction
endclass

class die;
    rand bit [3:0] pips;
endclass

class env extends uvm_env;
  coin c = new(7);
  die d = new;
  string st_c, st_d;

  function new(string name, uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    begin
      d.srandom(21);
//      ^^^^^^^ entity.name.function.sv
      st_d = d.get_randstate();
      st_c = c.get_randstate();
      c.randomize();
      d.randomize();

      if(c.side == d.pips && st_c == st_d) begin
        `uvm_info("RESULT", $sformatf("c.side = %0d d.pips = %0d SUCCESS", c.side, d.pips), UVM_LOW);
      end else begin
        `uvm_error("RESULT", $sformatf("c.side = %0d d.pips = %0d FAILED", c.side, d.pips));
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
