// SYNTAX TEST "source-text.sv"

// The arguments of a property or sequence instance are property or sequence
// expressions (16.8, 16.12, A.2.10), named or by position, and its formal
// arguments may be local, typed property or sequence, or untyped.

module m;
  property p_hold(local input logic x, property q);
//                ^^^^^ storage.modifier.local.sv
//                      ^^^^^ storage.modifier.input.sv
//                                     ^^^^^^^^ storage.type.property.sv
    x |-> q;
  endproperty
  sequence s_pair(local inout int c, sequence t, untyped u);
//                ^^^^^ storage.modifier.local.sv
//                      ^^^^^ storage.modifier.inout.sv
//                                   ^^^^^^^^ storage.type.sequence.sv
//                                               ^^^^^^^ storage.modifier.untyped.sv
    t ##1 u;
  endsequence
  sequence s_twice;
    s_pair(.c(n), .t(a ##1 b), .u(b[*2]));
//  ^^^^^^ meta.sequence-instance.sv entity.name.function.sv
//         ^ meta.sequence-instance.sv punctuation.definition.named-parameter-assignment.sv
//                 ^ variable.parameter.sv
//                     ^^ keyword.operator.cycle-delay.sv
//                                 ^ meta.consecutive-repetition.sv
//                                     ^^ meta.sequence-instance.sv
  endsequence
  a1: assert property (p_hold(.x(a), .q(a |=> b)));
//                     ^^^^^^ meta.property-instance.sv entity.name.function.sv
//                            ^ punctuation.definition.named-parameter-assignment.sv
//                                    ^ variable.parameter.sv
//                                        ^^^ keyword.operator.property.sv
  a2: assert property (p_hold(a, b |=> c));
//                                 ^^^ meta.property-instance.sv keyword.operator.property.sv
  a3: assert property (@(posedge clk) s_pair(n, a ##2 b, c) |-> d);
//                                    ^^^^^^ meta.property-instance.sv entity.name.function.sv
//                                                ^^ keyword.operator.cycle-delay.sv
//                                                          ^^^ keyword.operator.property.sv - meta.property-instance.sv
  a4: assert property (a within b);
//                       ^^^^^^ keyword.other.within.sv
  a5: assert property (a ##1 b[*] ##1 c[+]);
//                            ^^^ meta.consecutive-repetition.sv
//                             ^ keyword.operator.consecutive-repetition.sv
//                                     ^^^ meta.consecutive-repetition.sv
//                                      ^ keyword.operator.consecutive-repetition.sv
  always @(s_pair(n, a ##1 b, c)) x = 1;
//         ^^^^^^ meta.sequence-instance.sv entity.name.function.sv
//                     ^^ keyword.operator.cycle-delay.sv
//                                ^ variable.other.sv - meta.sequence-instance.sv
endmodule
