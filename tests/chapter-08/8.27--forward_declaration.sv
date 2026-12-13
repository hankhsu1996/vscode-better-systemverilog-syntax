// SYNTAX TEST "source-text.sv"

module linked_list;
  typedef class Cell;
//^^^^^^^ keyword.control.typedef.sv
//        ^^^^^ storage.type.class.sv
//              ^^^^ entity.name.type.sv

  class Chain;
    int unsigned length;
    Cell head;
  endclass

  class Cell;
    int payload;
    Cell next;
    Chain owner;
  endclass
endmodule
