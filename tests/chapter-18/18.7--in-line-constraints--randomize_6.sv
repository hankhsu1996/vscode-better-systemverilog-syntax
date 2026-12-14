// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

import uvm_pkg::*;
`include "uvm_macros.svh"

class backoff;
    rand int slots;
    int ceiling = 2;
endclass

function int pick(backoff b, int ceiling);
    pick = b.randomize() with (slots) { slots >= ceiling / 4; slots < ceiling; };
//                       ^^^^ keyword.other.with.sv
endfunction

class env extends uvm_env;

  backoff b = new;
  int ceiling;

  function new(string name, uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    begin
      ceiling = 64;
      pick(b, ceiling);
      if(b.slots >= ceiling / 4 && b.slots < ceiling) begin
        `uvm_info("RESULT", $sformatf("b.slots = %0d ceiling = %0d SUCCESS", b.slots, ceiling), UVM_LOW);
      end else begin
        `uvm_error("RESULT", $sformatf("b.slots = %0d ceiling = %0d FAILED", b.slots, ceiling));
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
