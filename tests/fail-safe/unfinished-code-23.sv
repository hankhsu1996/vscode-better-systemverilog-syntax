// SYNTAX TEST "source-text.sv"

// A constraint item left unfinished, before its name, its ";" or its block,
// ends at the keyword that closes the class, and an inline constraint block
// left unfinished ends at the keyword that closes its block

class unfinished_constraint_prototype;
  extern static constraint c
endclass
//<-------- storage.type.class.sv
class unfinished_constraint_header;
  static constraint
endclass
//<-------- storage.type.class.sv
class unfinished_constraint_block;
  constraint c { x > 0;
endclass
//<-------- storage.type.class.sv
module unfinished_inline_constraint;
  initial begin
    ok = c.randomize() with (x) { x > 0;
  end
//^^^ keyword.control.end.sv
endmodule
//<--------- storage.type.module.sv
module after;
//<------ storage.type.module.sv
endmodule
