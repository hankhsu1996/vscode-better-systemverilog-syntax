// SYNTAX TEST "source-text.sv"

// An item left without its semicolon ends at a keyword that starts an item and
// that no other token may stand before, such as always_comb or typedef. The
// right side of an initializer ends at any keyword.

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
  logic [3:0] w = 4'h0
  wire n;
//^^^^ storage.type.built-in.sv - meta.assignments.sv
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
  typedef int t;
//^^^^^^^ keyword.control.typedef.sv - meta.package-export-declaration.sv
endpackage

interface modports;
  modport mp (input a)
  always_comb a = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.modport-declaration.sv
endinterface

class class_items;
  int count = 0
  function void show(); endfunction
//^^^^^^^^ storage.type.function.sv - meta.assignments.sv
//                      ^^^^^^^^^^^ storage.type.function.sv
  const int k = 1
  typedef int u;
//^^^^^^^ keyword.control.typedef.sv
  parameter type T = int
  covergroup cg; endgroup
//^^^^^^^^^^ storage.type.covergroup.sv - meta.parameter-declaration.sv
  localparam int L = 1
  typedef int v;
//^^^^^^^ keyword.control.typedef.sv - meta.local-parameter-declaration.sv
  typedef int w
  covergroup cg2; endgroup
//^^^^^^^^^^ storage.type.covergroup.sv - meta.type-declaration.sv
  extern function void e()
  typedef int x;
//^^^^^^^ keyword.control.typedef.sv - meta.extern-declaration.sv
  extern task t()
  typedef int y;
//^^^^^^^ keyword.control.typedef.sv - meta.extern-declaration.sv
  constraint c
  typedef int z;
//^^^^^^^ keyword.control.typedef.sv - meta.class-constraint.sv
  int after;
//    ^^^^^ variable.other.sv
endclass
//<-------- storage.type.class.sv
