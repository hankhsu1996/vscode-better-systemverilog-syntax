// SYNTAX TEST "source-text.sv"

// An item left without its semicolon ends at the keyword that starts the next
// item, whatever kind of item it is.

module values;
  parameter int P = 1
  always_comb a = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.parameter-declaration.sv
//            ^ variable.other.sv
  localparam Q = 2
  initial b = 1;
//^^^^^^^ keyword.control.initial.sv - meta.local-parameter-declaration.sv
  localparam type T = int
  initial b = 1;
//^^^^^^^ keyword.control.initial.sv - meta.local-parameter-declaration.sv
  parameter int R
  initial b = 1;
//^^^^^^^ keyword.control.initial.sv - meta.parameter-declaration.sv
  defparam u.W = 3
  always_comb c = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.defparam-assignment.sv
  word_t #(4) v = 1
  always_comb d = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.data-declaration-or-module-instantiation.sv
endmodule

module items;
  typedef int t
  always_comb a = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.type-declaration.sv
  typedef enum {A, B} e_t
  always_comb a = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.type-declaration.sv
  nettype logic n_t
  always_comb a = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.net-type-declaration.sv
  sub u0 (.a(b))
  always_comb a = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.data-declaration-or-module-instantiation.sv
  sub #(1) u1 (.a(b))
  always_comb a = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.data-declaration-or-module-instantiation.sv
  genvar i
  always_comb a = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.genvar-declaration.sv
  bind sub chk c0 (.a(b))
  always_comb a = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.bind-directive.sv
  let f(x) = x + 1
  always_comb a = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.let-declaration.sv
  import p::*
  always_comb a = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.package-import-declaration.sv
  import "DPI-C" function void g()
  always_comb a = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.package-import-declaration.sv
  and g0 (y, a, b)
  always_comb a = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv
  alias a = b
  always_comb a = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.net-alias.sv
  default disable iff rst
  always_comb a = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.default-disable.sv
endmodule

package exports;
  export p::*
  function void f(); endfunction
//^^^^^^^^ storage.type.function.sv - meta.package-export-declaration.sv
endpackage

interface modports;
  modport mp (input a)
  always_comb a = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.modport-declaration.sv
endinterface

class class_items;
  const int k = 1
  function void f(); endfunction
//^^^^^^^^ storage.type.function.sv
  parameter type T = int
  task t(); endtask
//^^^^ storage.type.task.sv
  localparam int L = 1
  function void g(); endfunction
//^^^^^^^^ storage.type.function.sv
  typedef int u
  function void h(); endfunction
//^^^^^^^^ storage.type.function.sv
  constraint c
  function void j(); endfunction
//^^^^^^^^ storage.type.function.sv
  extern function void e()
  rand int r;
//^^^^ storage.modifier.rand.sv - meta.extern-declaration.sv
endclass
//<-------- storage.type.class.sv

module specify_items;
  specify
    specparam t = 1
    if (en) (a => b) = 1;
//  ^^ keyword.control.if.sv - meta.specparam-declaration.sv
    specparam PATHPULSE$ = 1
    if (en) (a => b) = 1;
//  ^^ keyword.control.if.sv - meta.specparam-declaration.sv
    pulsestyle_onevent o
    if (en) (a => b) = 1;
//  ^^ keyword.control.if.sv
    showcancelled o
    if (en) (a => b) = 1;
//  ^^ keyword.control.if.sv
  endspecify
endmodule
