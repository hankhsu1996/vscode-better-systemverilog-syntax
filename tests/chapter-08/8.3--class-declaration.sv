// SYNTAX TEST "source-text.sv"

// A class carries a meta scope that names its kind, from "class" to the closing
// label. Inside it one scope holds the header and one the items. Only "class"
// tells the kind, so a "virtual" before it stands outside.

  virtual class c #(type T = int) extends base;
//^^^^^^^ - meta.class-declaration.sv
//        ^^^^^ meta.class-declaration.sv meta.class-header.sv storage.type.class.sv
//              ^ meta.class-declaration.sv meta.class-header.sv entity.name.type.sv
    int x;
//  ^^^ meta.class-declaration.sv meta.class-body.sv
  endclass : c
//^^^^^^^^ meta.class-declaration.sv storage.type.class.sv - meta.class-body.sv
//           ^ meta.class-declaration.sv entity.name.type.sv

  package pk;
    class pc;
//        ^^ meta.package-body.sv meta.class-declaration.sv meta.class-header.sv entity.name.type.sv
    endclass
    int z;
//  ^^^ meta.package-body.sv - meta.class-declaration.sv
  endpackage
