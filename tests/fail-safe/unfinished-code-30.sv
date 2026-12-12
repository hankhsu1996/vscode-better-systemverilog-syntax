// SYNTAX TEST "source-text.sv"

// A parenthesis, a brace, a bracket or a group left open ends at the keyword that
// starts the next item, since no expression holds that keyword. So do the
// names of an enum, an attribute and the ports of an instance. A group in a
// pragma ends with its line.

module paren;
  initial x = (a +
  always_ff @(posedge clk) y <= 1;
//^^^^^^^^^ keyword.control.always_ff.sv - meta.parenthesis.sv
endmodule
module paren_in_declaration;
  int k = (a +
  initial y = 1;
//^^^^^^^ keyword.control.initial.sv - meta.parenthesis.sv
endmodule
module concatenation;
  initial x = {a,
  always_comb y = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.concatenation.sv
endmodule
module select;
  initial x = a[1 +
  always_comb y = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.dimension.sv
endmodule
module call;
  initial x = f(a,
  always_comb y = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.tf-call.sv
endmodule
module system_call;
  initial $display(a,
  always_comb y = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.system-tf-call.sv
endmodule
module condition;
  initial if (a &&
  always_comb y = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.conditional-statement.sv
endmodule
module event_control;
  initial @(posedge clk
  always_comb y = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.event-control.sv
endmodule
module enum_names;
  typedef enum {A, B
  always_comb y = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.enum.sv
endmodule
module attribute;
  (* full_case
  always_comb y = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.attribute-instance.sv
endmodule
module instance_ports;
  sub u (.a(x),
  always_comb y = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.data-declaration-or-module-instantiation.sv
endmodule
module pragma;
  `pragma foo (a
  always_comb y = 1;
//^^^^^^^^^^^ keyword.control.always_comb.sv
endmodule
class class_paren;
  int x = (a +
  function void f(); endfunction
//^^^^^^^^ storage.type.function.sv - meta.parenthesis.sv
  rand int r;
//^^^^ storage.modifier.rand.sv - meta.parenthesis.sv
endclass
module after;
//<------ storage.type.module.sv
endmodule
