// SYNTAX TEST "source-text.sv"

// Comment after define
`define MY_VAR 1 // Line comment
//               ^^^^^^^^^^^^^^^ comment.line.sv
`define MY_VAR 1 /* Block comment */
//               ^^^^^^^^^^^^^^^^^^^ comment.block.sv

`MACRO_TASK_BODY(
  super.setup();
//^^^^^ variable.language.super.sv
//      ^^^^^ entity.name.function.sv
  my_sig = '0;
//^^^^^^ variable.other.sv
//         ^^ constant.numeric.unbased-unsized.sv
  `RESET();
//^^^^^^ entity.name.function.preprocessor.sv
  @(posedge clk);
//  ^^^^^^^ keyword.other.posedge.sv
)


`define MACRO_FUNC(name) \
  logic \escapeIdentifier ;
//^^^^^ storage.type.built-in.sv
//      ^^^^^^^^^^^^^^^^^ variable.other.sv

`define MACRO_FUNC(name) \
  logic \escapeIdentifier``name`` ;
//^^^^^ storage.type.built-in.sv
//      ^^^^^^^^^^^^^^^^^ variable.other.sv
//                       ^^ keyword.operator.macro-concatenation.sv
//                         ^^^^ variable.other.sv
//                             ^^ keyword.operator.macro-concatenation.sv

`define TAGGED(t,body) `"<`\`"t`\`"> body`"
//                     ^^ constant.character.escape.sv
//                        ^^^^ constant.character.escape.sv
//                             ^^^^ constant.character.escape.sv
//                                       ^^ constant.character.escape.sv

`define TAGGED(t,body) (`"<`\`"t`\`"> body`")
//                      ^^ constant.character.escape.sv
//                         ^^^^ constant.character.escape.sv
//                              ^^^^ constant.character.escape.sv
//                                        ^^ constant.character.escape.sv

`define MY_KEYWORD posedge
//                 ^^^^^^^ keyword.other.posedge.sv

// Macros DO expand inside the `define `"..."` string construct, so a macro
// reference there stays highlighted (unlike an ordinary "..." string).
`define WRAP(v) `"start `INNER v`"
//                      ^^^^^^ entity.name.function.preprocessor.sv

// Token paste `` on an uppercase macro argument, in an expression. Both the
// operator and the pasted suffix must be highlighted (no bogus macro ref).
`define TIE(NAME) assign NAME``_q = NAME``_d;
//                       ^^^^ variable.other.sv
//                           ^^ keyword.operator.macro-concatenation.sv
//                             ^^ variable.other.sv
//                                  ^^^^ variable.other.sv
//                                      ^^ keyword.operator.macro-concatenation.sv
//                                        ^^ variable.other.sv

// The name of a macro call ends at its identifier, even where a ")" followed
// by "(" stands later in its arguments or after them
module report_m;
  initial begin
    `report_error("ID", $sformatf("got (%0d) (%0d)", got, want))
//  ^^^^^^^^^^^^^ entity.name.function.preprocessor.sv
//               ^ punctuation.section.group.begin.sv
//                ^^^^ string.quoted.double.sv
//                      ^^^^^^^^^ entity.name.function.sv
//                                ^^^^^^^^^^^^^^^^^ string.quoted.double.sv
//                                                   ^^^ variable.other.sv
//                                                        ^^^^ variable.other.sv
//                                                             ^ punctuation.section.group.end.sv
    `pair(first) (second);
//  ^^^^^ entity.name.function.preprocessor.sv
//        ^^^^^ variable.other.sv
//                ^^^^^^ variable.other.sv
  end
//^^^ keyword.control.end.sv
endmodule

// The name of a text macro is a name wherever it stands, and a usage marks
// only its name, so its arguments keep their own colors
`define WIDTH 8
//      ^^^^^ entity.name.function.preprocessor.sv
`define LARGER(a, b) ((a) > (b) ? (a) : (b))
//      ^^^^^^ entity.name.function.preprocessor.sv
`ifdef WIDTH
//     ^^^^^ entity.name.function.preprocessor.sv
`elsif LARGER
//     ^^^^^^ entity.name.function.preprocessor.sv
`endif
`ifndef DEPTH
//      ^^^^^ entity.name.function.preprocessor.sv
`undef WIDTH
//     ^^^^^ entity.name.function.preprocessor.sv
`endif
module macro_names;
  logic [`WIDTH-1:0] data;
//       ^^^^^^ meta.preprocessor.text-macro-usage.sv entity.name.function.preprocessor.sv
//                   ^^^^ variable.other.sv
  initial begin
    `report_info("ID", $sformatf("%0d", data), 0)
//  ^^^^^^^^^^^^ meta.preprocessor.text-macro-usage.sv entity.name.function.preprocessor.sv
//              ^ punctuation.section.group.begin.sv - meta.preprocessor.text-macro-usage.sv
//               ^^^^ string.quoted.double.sv - meta.preprocessor.text-macro-usage.sv
//                   ^ punctuation.separator.comma.sv - meta.preprocessor.text-macro-usage.sv
//                                              ^ punctuation.section.group.end.sv - meta.preprocessor.text-macro-usage.sv
    $display("%s:%0d", `__FILE__, `__LINE__);
//                     ^^^^^^^^^ meta.preprocessor.text-macro-usage.sv entity.name.function.preprocessor.sv
//                                ^^^^^^^^^ meta.preprocessor.text-macro-usage.sv entity.name.function.preprocessor.sv
  end
//^^^ keyword.control.end.sv
endmodule

