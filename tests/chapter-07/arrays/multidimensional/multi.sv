// SYNTAX TEST "source-text.sv"

module multi_declaration();

// Both names share the packed dimensions; each has its own unpacked ones.
logic [3:0] [9:0] samples [0:1] [0:7], spare [16];
//    ^^^^^ meta.dimension.sv
//          ^^^^^ meta.dimension.sv
//                ^^^^^^^ variable.other.sv
//                        ^^^^^ meta.dimension.sv
//                              ^^^^^ meta.dimension.sv
//                                   ^ punctuation.separator.comma.sv
//                                     ^^^^^ variable.other.sv
//                                           ^^^^ meta.dimension.sv

endmodule
