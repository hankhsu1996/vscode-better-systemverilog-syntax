// SYNTAX TEST "source-text.sv"

// A construct left unfinished after its first keyword ends at the keyword
// that closes the block around it

module unfinished_assertion;
  initial begin
    assert
  end
//^^^ keyword.control.end.sv
  initial begin
    cover
  end
//^^^ keyword.control.end.sv
endmodule
//<--------- storage.type.module.sv
module unfinished_clocking;
  default clocking
endmodule
//<--------- storage.type.module.sv
module unfinished_clocking_name;
  clocking cb
endmodule
//<--------- storage.type.module.sv
module unfinished_default;
  default
endmodule
//<--------- storage.type.module.sv
module unfinished_wait;
  initial begin
    wait
  end
//^^^ keyword.control.end.sv
  initial begin
    disable
  end
//^^^ keyword.control.end.sv
endmodule
//<--------- storage.type.module.sv
module unfinished_prefix;
  always @
    begin
//  ^^^^^ keyword.control.begin.sv
    end
//  ^^^ keyword.control.end.sv
  initial #
    begin
//  ^^^^^ keyword.control.begin.sv
    end
//  ^^^ keyword.control.end.sv
  clocking cb @
  endclocking
//^^^^^^^^^^^ storage.type.clocking.sv
  initial begin
    ##
  end
//^^^ keyword.control.end.sv
endmodule
//<--------- storage.type.module.sv
module unfinished_block_label;
  initial begin :
  end
//^^^ keyword.control.end.sv
  initial fork :
  join
//^^^^ keyword.control.join.sv
endmodule
//<--------- storage.type.module.sv
module unfinished_virtual;
  virtual
endmodule
//<--------- storage.type.module.sv
module unfinished_extern;
  extern
endmodule
//<--------- storage.type.module.sv
class unfinished_class_extern;
  extern
endclass
//<-------- storage.type.class.sv
class unfinished_pure;
  pure
endclass
//<-------- storage.type.class.sv
class unfinished_pure_virtual;
  pure virtual
endclass
//<-------- storage.type.class.sv
package unfinished_program;
  program
endpackage
//<---------- storage.type.package.sv
module after;
//<------ storage.type.module.sv
endmodule
