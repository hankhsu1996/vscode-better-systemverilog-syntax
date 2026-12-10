// SYNTAX TEST "source-text.sv"

// An item of a class, a constraint, a covergroup or a let declaration left
// unfinished ends at the keyword or the brace that closes the block around it.

class holder;
  const int limit = 4
endclass
//<-------- storage.type.class.sv
class holder;
  rand int a, b;
  constraint order {
    solve a
  }
//^ punctuation.section.braces.end.sv
  constraint order2 {
    solve a before b
  }
//^ punctuation.section.braces.end.sv
  constraint soft_off {
    disable soft a
  }
//^ punctuation.section.braces.end.sv
  constraint weights {
    a dist { 0 := 1, 1 := 2
  }
endclass
//<-------- storage.type.class.sv
class holder;
  typedef enum { IDLE = 0, BUSY
endclass
//<-------- storage.type.class.sv
class holder;
  typedef enum { IDLE = 0
endclass
//<-------- storage.type.class.sv
class holder;
  task run(int count = 1
endclass
//<-------- storage.type.class.sv
module cover_items;
  covergroup cg;
    option.per_instance = 1
  endgroup
//^^^^^^^^ storage.type.covergroup.sv
  covergroup cg2;
    type_option.weight = 2
  endgroup
//^^^^^^^^ storage.type.covergroup.sv
  covergroup cg3;
    ab: cross a, b {
      bins first = binsof(a) matches 1
    }
  endgroup
//^^^^^^^^ storage.type.covergroup.sv
endmodule
//<--------- storage.type.module.sv
module lets;
  let max(a, b = 0
endmodule
//<--------- storage.type.module.sv
module lets;
  let min(a, b) = a < b ? a : b
endmodule
//<--------- storage.type.module.sv
module after_items;
//<------ storage.type.module.sv
endmodule
