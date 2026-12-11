// SYNTAX TEST "source-text.sv"

// A `` in macro text joins two tokens into one (22.5.1), so a name may be
// built from a macro argument wherever a name stands.

`define DRIVE(n) assign `PREFIX``n = 1'b0;
//                             ^^ keyword.operator.macro-concatenation.sv
//                               ^ variable.other.sv
`define BLOCK(n) initial begin : blk_``n end : blk_``n
//                               ^^^^ variable.other.block.sv
//                                   ^^ variable.other.block.sv keyword.operator.macro-concatenation.sv
//                                       ^^^ keyword.control.end.sv
//                                                 ^^ variable.other.block.sv keyword.operator.macro-concatenation.sv
`define CROSS(n) covergroup cg; cp_a: coverpoint a; c_``n : cross cp_``n, cp_a; endgroup
//                                                                ^^^ variable.other.sv
//                                                                   ^^ variable.other.sv keyword.operator.macro-concatenation.sv
