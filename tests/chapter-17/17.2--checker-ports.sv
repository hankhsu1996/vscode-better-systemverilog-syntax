// SYNTAX TEST "source-text.sv"

// A port of a checker has a direction, and an output port may have a default
// value (17.2, A.1.8).

checker chk (input logic a, output bit b = 1'b0, untyped c);
//           ^^^^^ storage.modifier.input.sv
//                          ^^^^^^ storage.modifier.output.sv
//                                       ^ keyword.operator.assignment.sv
//                                               ^^^^^^^ storage.modifier.untyped.sv
endchecker
