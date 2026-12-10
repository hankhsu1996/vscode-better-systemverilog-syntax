// SYNTAX TEST "source-text.sv"

// A soft union may leave out packed, and its members may differ in size

  typedef union soft {
//^^^^^^^ keyword.control.typedef.sv
//        ^^^^^ storage.type.union.sv
//              ^^^^ storage.modifier.soft.sv
    logic [3:0] narrow;
    logic [7:0] wide;
  } pair_t;
//^ punctuation.section.braces.end.sv
//  ^^^^^^ entity.name.type.sv

  typedef union soft packed signed {
//              ^^^^ storage.modifier.soft.sv
//                   ^^^^^^ storage.modifier.packed.sv
//                          ^^^^^^ storage.modifier.signed.sv
    bit [1:0] tag;
  } small_t;
//  ^^^^^^^ entity.name.type.sv
