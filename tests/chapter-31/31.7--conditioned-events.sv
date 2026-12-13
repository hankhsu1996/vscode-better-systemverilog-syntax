// SYNTAX TEST "source-text.sv"

// Timing checks whose events are conditioned with &&&, on a latch that is
// checked only while its output is enabled.

module latch_bank (input g, input d, input oe_n, input ready, input test);
  specify
    $hold( negedge g &&& (test !== 1'b1), d, 2 );
//                   ^^^ keyword.operator.timing-check-condition.sv
//                             ^^^ keyword.operator.comparison.sv
    $setup( d, negedge g &&& ready, 6 );
//                       ^^^ keyword.operator.timing-check-condition.sv
//                           ^^^^^ variable.other.sv
    $setup( d, negedge g &&& (~oe_n), 6 );
//                            ^ keyword.operator.bitwise.sv
//                             ^^^^ variable.other.sv
    $hold( negedge g &&& oe_n, d, 1 );
//                       ^^^^ variable.other.sv
    $setup( d, negedge g, 4 );
//                        ^ constant.numeric.integer.sv
  endspecify
endmodule
