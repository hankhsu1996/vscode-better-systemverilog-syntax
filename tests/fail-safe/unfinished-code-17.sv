// SYNTAX TEST "source-text.sv"

// A statement left without its semicolon ends at the keyword that closes the
// block around it, and so does a function left without endfunction. A quoted
// string left without its closing quote ends at the end of its line.

module statements;
  initial begin
    x = 1
  end
//^^^ keyword.control.end.sv
  initial case (s)
    0: y = 2
  endcase
//^^^^^^^ keyword.control.endcase.sv
  initial fork
    z = 3
  join
//^^^^ keyword.control.join.sv
endmodule
//<--------- storage.type.module.sv
module after_statements;
//<------ storage.type.module.sv
endmodule

class holder;
  function new();
    super.new(5
endclass
//<-------- storage.type.class.sv
module after_constructor;
//<------ storage.type.module.sv
endmodule

class holder;
  function void fill();
    x = 1;
endclass
//<-------- storage.type.class.sv
module after_function;
//<------ storage.type.module.sv
endmodule

module strings;
  initial begin
    $display("no closing quote
  end
//^^^ keyword.control.end.sv
endmodule
//<--------- storage.type.module.sv

`define MESSAGE `"no closing quote
module after_macro;
//<------ storage.type.module.sv
endmodule

module attributes;
  (* keep = 1
endmodule
//<--------- storage.type.module.sv
module after_attributes;
//<------ storage.type.module.sv
endmodule
