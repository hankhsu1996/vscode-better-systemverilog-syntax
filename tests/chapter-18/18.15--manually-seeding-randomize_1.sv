// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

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
