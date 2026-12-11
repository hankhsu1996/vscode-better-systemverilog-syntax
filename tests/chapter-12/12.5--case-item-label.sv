// SYNTAX TEST "source-text.sv"

// An item of a case reads its label, the expressions, the pattern or the range
// list before its colon, apart from the statement after the colon (12.5,
// 12.6.1, 18.16, A.6.7). A label may hold any operator and a statement any
// token. The statement may be a block or an if with an else, and the next
// label starts where it ends.

module m;
  initial begin
    case (1'b1)
      a <= b: c = 1;
//      ^^ keyword.operator.relational.sv
//              ^ keyword.operator.assignment.sv
      s.f, g(x): obj.m();
//     ^ punctuation.accessor.dot.sv
//                  ^ punctuation.accessor.dot.sv
      1: begin
        d = 1;
      end
      k <= 1: d = 2;
//      ^^ keyword.operator.relational.sv
      2: begin : blk
      end : blk
      k <= 2: d = 3;
//      ^^ keyword.operator.relational.sv
      3: if (c) d = 4;
      else d <= 5;
//    ^^^^ keyword.control.else.sv
//           ^^ meta.assignments.sv keyword.operator.assignment.sv
      k <= 3: d = 6;
//      ^^ keyword.operator.relational.sv
      4: do d++; while (c);
      k <= 4: d = 7;
//      ^^ keyword.operator.relational.sv
      5: case (d)
        0: e = 1;
      endcase
      k <= 5: d = 8;
//      ^^ keyword.operator.relational.sv
      c ? k : m: d = 10;
//          ^ punctuation.separator.colon.sv
//            ^ variable.other.sv - variable.other.block.sv
//             ^ punctuation.separator.colon.sv
      c ? pkg::k : m: d = 11;
//                 ^ variable.other.sv - variable.other.block.sv
      default d = 9;
//              ^ keyword.operator.assignment.sv
    endcase
    case (v) matches
      tagged Valid .n &&& (n > 0): x = n;
//                 ^ punctuation.definition.pattern.sv
//                  ^ variable.other.sv
//                    ^^^ keyword.operator.andandand.sv
      .*: obj.m();
//    ^^ punctuation.definition.wildcard.sv
//           ^ punctuation.accessor.dot.sv
      .a: disable blk;
//        ^^^^^^^ keyword.control.disable.sv - meta.default-disable.sv
      .b: -> e;
//    ^ punctuation.definition.pattern.sv
      .c: ->> e;
//    ^ punctuation.definition.pattern.sv
      .d: x = n;
//    ^ punctuation.definition.pattern.sv
    endcase
    case (v) inside
      [1:3], 5: x = 1;
//     ^ constant.numeric.integer.sv
      k <= 6: obj.m();
//      ^^ keyword.operator.relational.sv
//               ^ punctuation.accessor.dot.sv
    endcase
    randcase
      a <= b: c = 1;
//      ^^ keyword.operator.relational.sv
//              ^ keyword.operator.assignment.sv
    endcase
  end
  function int f(t v);
    case (v) matches
      .a: return 1;
      .b: return 2;
//    ^ punctuation.definition.pattern.sv
    endcase
  endfunction
endmodule
