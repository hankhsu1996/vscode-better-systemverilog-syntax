// SYNTAX TEST "source-text.sv"

// A parenthesis, a brace, a bracket or a group left open ends at a keyword
// that starts an item and that no other token may stand before, such as
// always_comb or initial. So do the ports of an instance. A group in a pragma
// ends with its line, since a directive takes one line (22.2).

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
module after;
//<------ storage.type.module.sv
endmodule
