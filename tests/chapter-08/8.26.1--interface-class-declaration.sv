// SYNTAX TEST "source-text.sv"

// An interface class carries a meta scope that names its kind, from "class" to
// the closing label. Inside it one scope holds the header and one the items.
// Only "class" tells it from an interface, so the "interface" before it stands
// outside.

  interface class ic extends base_if;
//^^^^^^^^^ storage.type.interface.sv - meta.interface-class-declaration.sv meta.interface-declaration.sv
//          ^^^^^ meta.interface-class-declaration.sv meta.interface-class-header.sv storage.type.class.sv
//                ^^ meta.interface-class-declaration.sv meta.interface-class-header.sv entity.name.type.sv
    pure virtual function void f();
//  ^^^^ meta.interface-class-declaration.sv meta.interface-class-body.sv
  endclass : ic
//^^^^^^^^ meta.interface-class-declaration.sv storage.type.class.sv - meta.interface-class-body.sv
//           ^^ meta.interface-class-declaration.sv entity.name.type.sv
  t_word after_ic;
//^^^^^^ - meta.interface-class-declaration.sv meta.interface-declaration.sv

  interface
    class on_next_line;
//  ^^^^^ meta.interface-class-declaration.sv storage.type.class.sv - meta.interface-declaration.sv
//        ^^^^^^^^^^^^ meta.interface-class-declaration.sv meta.interface-class-header.sv entity.name.type.sv
  endclass

  // A comment may touch the closer
  interface class touches;
  endclass : touches// a comment
  t_word after_comment;
//^^^^^^ - meta.interface-class-declaration.sv meta.interface-declaration.sv

  // A class after an interface is no interface class
  interface bus;
  endinterface
  class k;
//^^^^^ meta.class-declaration.sv storage.type.class.sv - meta.interface-class-declaration.sv
  endclass

  package pk;
    interface class pic;
//                  ^^^ meta.package-body.sv meta.interface-class-declaration.sv meta.interface-class-header.sv entity.name.type.sv
    endclass
    int z;
//  ^^^ meta.package-body.sv - meta.interface-class-declaration.sv
  endpackage
