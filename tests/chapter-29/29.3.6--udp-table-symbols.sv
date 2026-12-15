// SYNTAX TEST "source-text.sv"

// Every symbol of Table 29-1 is a value of the table. Each is one character,
// so symbols may stand together without a space between them.

  primitive mux (y, s, a, b);
    output y;
    input s, a, b;
    table
      0 1 ? : 1 ;
//    ^ meta.state-table.sv constant.numeric.level-symbol.sv
//      ^ constant.numeric.level-symbol.sv
//        ^ constant.numeric.level-symbol.sv - keyword.operator.ternary.sv
//          ^ punctuation.separator.colon.sv
//            ^ constant.numeric.level-symbol.sv
//              ^ punctuation.terminator.semicolon.sv
      1?0:0;
//    ^ constant.numeric.level-symbol.sv
//     ^ constant.numeric.level-symbol.sv
//      ^ constant.numeric.level-symbol.sv
//       ^ punctuation.separator.colon.sv
//        ^ constant.numeric.level-symbol.sv
//         ^ punctuation.terminator.semicolon.sv
      x X b : x ; // a comment after a row
//    ^ constant.numeric.level-symbol.sv
//      ^ constant.numeric.level-symbol.sv
//        ^ constant.numeric.level-symbol.sv
//                ^^ comment.line.sv
      B /* a comment */ 1 1 : X ;
//    ^ constant.numeric.level-symbol.sv
//      ^^^^^^^^^^^^^^^ comment.block.sv
//                      ^ constant.numeric.level-symbol.sv
`ifdef WITH_Z
      z 0 0 : x ;
//    ^ - constant.numeric.level-symbol.sv constant.numeric.edge-symbol.sv
`endif
    endtable
//  ^^^^^^^^ storage.type.table.sv
  endprimitive

  primitive flop (q, clk, d);
    output q;
    reg q;
    input clk, d;
    table
      r 0 : ? : 0 ;
//    ^ constant.numeric.edge-symbol.sv - variable.other.sv
//      ^ constant.numeric.level-symbol.sv
//          ^ constant.numeric.level-symbol.sv
//              ^ constant.numeric.level-symbol.sv
      R 1 : ? : 1 ;
//    ^ constant.numeric.edge-symbol.sv
      f ? : ? : - ;
//    ^ constant.numeric.edge-symbol.sv
//              ^ constant.numeric.no-change.sv - keyword.operator.arithmetic.sv
      F ? : ? : - ;
//    ^ constant.numeric.edge-symbol.sv
      p1:?:-;
//    ^ constant.numeric.edge-symbol.sv
//     ^ constant.numeric.level-symbol.sv
//         ^ constant.numeric.no-change.sv
      P 1 : ? : 1 ;
//    ^ constant.numeric.edge-symbol.sv
      n ? : ? : - ;
//    ^ constant.numeric.edge-symbol.sv
      N ? : ? : - ;
//    ^ constant.numeric.edge-symbol.sv
      ? * : ? : - ;
//      ^ constant.numeric.edge-symbol.sv - keyword.operator.arithmetic.sv
      (01) 0 : ? : 0 ;
//    ^ meta.edge-indicator.sv punctuation.section.group.begin.sv
//     ^ meta.edge-indicator.sv constant.numeric.level-symbol.sv
//      ^ meta.edge-indicator.sv constant.numeric.level-symbol.sv
//       ^ meta.edge-indicator.sv punctuation.section.group.end.sv
//         ^ constant.numeric.level-symbol.sv - meta.edge-indicator.sv
      ( 0 x ) 1 : ? : 1 ;
//      ^ meta.edge-indicator.sv constant.numeric.level-symbol.sv
//        ^ meta.edge-indicator.sv constant.numeric.level-symbol.sv
//          ^ meta.edge-indicator.sv punctuation.section.group.end.sv
      (?0) ? : ? : - ;
//     ^ constant.numeric.level-symbol.sv
      0 (bx) : ? : - ;
//       ^ meta.edge-indicator.sv constant.numeric.level-symbol.sv
//        ^ meta.edge-indicator.sv constant.numeric.level-symbol.sv
//           ^ - meta.edge-indicator.sv
    endtable
  endprimitive
