// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

import uvm_pkg::*;
`include "uvm_macros.svh"

class window;
    rand bit [7:0] lo, hi;
    rand bit [3:0] step;
    constraint order_c { hi > lo + step; }
endclass

class env extends uvm_env;

  window obj = new;

  function new(string name, uvm_component parent = null);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    begin
      obj.randomize() with { lo >= step; };
//                    ^^^^ keyword.other.with.sv
//                         ^ punctuation.section.braces.begin.sv
//                           ^^ variable.other.sv
//                              ^^ keyword.operator.relational.sv
//                                 ^^^^ variable.other.sv
//                                     ^ punctuation.terminator.semicolon.sv
//                                       ^ punctuation.section.braces.end.sv
      if(obj.hi > obj.lo + obj.step && obj.lo >= obj.step) begin
        `uvm_info("RESULT", $sformatf("obj.lo = %0d obj.hi = %0d obj.step = %0d SUCCESS", obj.lo, obj.hi, obj.step), UVM_LOW);
      end else begin
        `uvm_error("RESULT", $sformatf("obj.lo = %0d obj.hi = %0d obj.step = %0d FAILED", obj.lo, obj.hi, obj.step));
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
