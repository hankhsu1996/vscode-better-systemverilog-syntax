// SYNTAX TEST "source-text.sv"

// The header of a tagged union ends where "tagged" starts the members
module tagged_union_header;
  typedef union tagged packed { void none; int some; } opt_t;
//        ^^^^^ meta.struct-header.sv storage.type.union.sv
//              ^^^^^^ meta.union-tagged.sv storage.modifier.tagged.sv
//                            ^ - meta.struct-header.sv
//                                   ^^^^ - meta.struct-header.sv
endmodule
