// SYNTAX TEST "source-text.sv"

// The two forms of a UDP header, the header that takes the ports of an extern
// declaration with (.*), and the port declarations after a header.

  primitive and_or (y, a, b, c);
//^^^^^^^^^ meta.udp-declaration.sv meta.udp-header.sv storage.type.primitive.sv
//          ^^^^^^ meta.udp-declaration.sv meta.udp-header.sv entity.name.type.sv
//                  ^ variable.other.sv
//                     ^ variable.other.sv
//                             ^ meta.udp-declaration.sv meta.udp-body.sv punctuation.terminator.semicolon.sv
    output y;
//  ^^^^^^ meta.udp-body.sv storage.modifier.output.sv
//         ^ variable.other.sv
    input a, b,
//  ^^^^^ meta.udp-body.sv storage.modifier.input.sv
//        ^ variable.other.sv
//           ^ variable.other.sv
      c;
//    ^ variable.other.sv
    table
//  ^^^^^ meta.udp-body.sv meta.state-table.sv storage.type.table.sv
      1 1 ? : 1 ;
    endtable
//  ^^^^^^^^ meta.state-table.sv storage.type.table.sv
  endprimitive
//^^^^^^^^^^^^ meta.udp-declaration.sv storage.type.primitive.sv

  (* cell *) primitive
//           ^^^^^^^^^ meta.udp-header.sv storage.type.primitive.sv
    /* a comment */ latch_q (output reg q = 1'b0, input en, d);
//                  ^^^^^^^ meta.udp-header.sv entity.name.type.sv
//                           ^^^^^^ storage.modifier.output.sv
//                                  ^^^ storage.type.built-in.sv
//                                      ^ variable.other.sv
//                                          ^^^^ constant.numeric.binary.sv
//                                                ^^^^^ storage.modifier.input.sv
    table
      1 0 : ? : 0 ;
    endtable
  endprimitive : latch_q
//^^^^^^^^^^^^ storage.type.primitive.sv
//             ^ punctuation.separator.colon.sv
//               ^^^^^^^ entity.name.type.sv

  extern primitive buf_n (y, a);
//^^^^^^ meta.extern-declaration.sv storage.modifier.extern.sv
//       ^^^^^^^^^ meta.udp-header.sv storage.type.primitive.sv
//                 ^^^^^ meta.udp-header.sv entity.name.type.sv
//                        ^ variable.other.sv
//                             ^ punctuation.terminator.semicolon.sv
  extern primitive flop (output reg q, input clk, d);
//       ^^^^^^^^^ storage.type.primitive.sv
//                 ^^^^ entity.name.type.sv
//                                  ^ variable.other.sv

  primitive buf_n (.*);
//^^^^^^^^^ storage.type.primitive.sv
//                 ^^ punctuation.definition.wildcard.sv
    output y;
//  ^^^^^^ storage.modifier.output.sv
    input a;
    table
      0 : 1 ;
    endtable
  endprimitive

  primitive flop (.*);
    reg q;
//  ^^^ meta.udp-body.sv storage.type.built-in.sv
//      ^ variable.other.sv
    table
      r 1 : ? : 1 ;
    endtable
  endprimitive

  primitive toggle (q, t);
    output reg q = 1'b0;
//  ^^^^^^ storage.modifier.output.sv
//         ^^^ storage.type.built-in.sv
//             ^ variable.other.sv
//               ^ keyword.operator.assignment.sv
//                 ^^^^ constant.numeric.binary.sv
//                     ^ punctuation.terminator.semicolon.sv
    input t;
    table
      r : 0 : 1 ;
    endtable
  endprimitive

  module after;
//^^^^^^ storage.type.module.sv - meta.udp-declaration.sv
  endmodule
