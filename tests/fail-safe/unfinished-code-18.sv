// SYNTAX TEST "source-text.sv"

// An item of a module, an interface, a program or a package left without its
// semicolon or its closing parenthesis ends at the keyword that closes the
// block around it.

module items;
  default disable iff rst
endmodule
//<--------- storage.type.module.sv
module items;
  defparam top.width = 8
endmodule
//<--------- storage.type.module.sv
module items;
  bind target checker_mod inst
endmodule
//<--------- storage.type.module.sv
module items;
  genvar i
endmodule
//<--------- storage.type.module.sv
module items;
  and g1 (y, a, b
endmodule
//<--------- storage.type.module.sv
module items;
  pullup (net_a
endmodule
//<--------- storage.type.module.sv
module items;
  pulldown (net_a
endmodule
//<--------- storage.type.module.sv
module items;
  cmos c1 (y, a, n, p
endmodule
//<--------- storage.type.module.sv
module items;
  bufif0 b1 (y, a, en
endmodule
//<--------- storage.type.module.sv
module items;
  nmos n1 (y, a, g
endmodule
//<--------- storage.type.module.sv
module items;
  tranif0 t1 (a, b, c
endmodule
//<--------- storage.type.module.sv
module items;
  tran t2 (a, b
endmodule
//<--------- storage.type.module.sv
module items;
  fifo #(8) buffer
endmodule
//<--------- storage.type.module.sv
module items;
  fifo #(.DEPTH(8) buffer ();
endmodule
//<--------- storage.type.module.sv
module items;
  fifo buffer (.din(a), .dout
endmodule
//<--------- storage.type.module.sv
module items;
  specify
    pulsestyle_onevent out
  endspecify
//^^^^^^^^^^ storage.type.specify.sv
  specify
    showcancelled out
  endspecify
//^^^^^^^^^^ storage.type.specify.sv
  specify
    noshowcancelled out
  endspecify
//^^^^^^^^^^ storage.type.specify.sv
  specify
    pulsestyle_ondetect out
  endspecify
//^^^^^^^^^^ storage.type.specify.sv
  specify
    (a => b) = 1
  endspecify
//^^^^^^^^^^ storage.type.specify.sv
  specify
    (posedge clk => (q : d
  endspecify
//^^^^^^^^^^ storage.type.specify.sv
  specify
    $setup(d, posedge clk &&& en
  endspecify
//^^^^^^^^^^ storage.type.specify.sv
endmodule
//<--------- storage.type.module.sv
module items (a, b
endmodule
//<--------- storage.type.module.sv
module items #(type T = int
endmodule
//<--------- storage.type.module.sv
interface bus (input clk
endinterface
//<------------ storage.type.interface.sv
program test (input clk
endprogram
//<---------- storage.type.program.sv
package pkg
endpackage
//<---------- storage.type.package.sv
package pkg;
  import other::*
endpackage
//<---------- storage.type.package.sv
package pkg;
  export other::*
endpackage
//<---------- storage.type.package.sv
package pkg;
  import "DPI-C" function void c_fn()
endpackage
//<---------- storage.type.package.sv
package pkg;
  nettype logic [7:0] wide with resolve
endpackage
//<---------- storage.type.package.sv
interface bus;
  modport master (input clk
endinterface
//<------------ storage.type.interface.sv
interface bus;
  clocking cb @(posedge clk);
    default input #1
  endclocking
//^^^^^^^^^^^ storage.type.clocking.sv
  clocking cb2 @(posedge clk);
    input data = top.data
  endclocking
//^^^^^^^^^^^ storage.type.clocking.sv
endinterface
//<------------ storage.type.interface.sv
module after_items;
//<------ storage.type.module.sv
endmodule
