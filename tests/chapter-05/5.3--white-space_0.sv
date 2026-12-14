// SYNTAX TEST "source-text.sv"

// The meta scope of a construct ends with its last token. The white space
// after it belongs to what surrounds the construct.

  module m;
    initial x = f(a) + {b, c} + y[1] ;
//                 ^ meta.tf-call.sv punctuation.section.group.end.sv
//                  ^ - meta.tf-call.sv
//                          ^ meta.concatenation.sv punctuation.section.braces.end.sv
//                           ^ - meta.concatenation.sv
//                                 ^ meta.dimension.sv
//                                  ^ - meta.dimension.sv
    property q; (a | b) && c; endproperty
//                    ^ meta.sequence-expr-parenthesis.sv punctuation.section.group.end.sv
//                     ^ - meta.sequence-expr-parenthesis.sv
    initial begin : blk
    end : blk   // a comment
//  ^^^ meta.seq-block.sv
//        ^^^ meta.seq-block.sv
//           ^^^ - meta.seq-block.sv
    initial fork
    join   // a comment
//  ^^^^ meta.par-block.sv
//      ^^^ - meta.par-block.sv
  endmodule : m   // a comment
//^^^^^^^^^ meta.module-declaration.sv
//            ^ meta.module-declaration.sv
//             ^^^ - meta.module-declaration.sv
