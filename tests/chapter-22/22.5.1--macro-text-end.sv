// SYNTAX TEST "source-text.sv"

// A macro's text ends at a newline that no backslash continues (22.5.1), and
// anything its text opens ends with it, so the line after the macro is read
// as source again. A block comment or a triple-quoted string may hold
// newlines inside the macro text, and a region continued on the next line by
// a backslash stays open until its own closer. A one-line comment ends before
// such a backslash, so the text goes on after it.

`define OPEN_BEGIN begin
  module m1;
//^^^^^^ storage.type.module.sv - meta.macro-definition.sv
  endmodule

`define OPEN_FORK fork
  module m2;
//^^^^^^ storage.type.module.sv - meta.macro-definition.sv
  endmodule

`define OPEN_CALL f(a,
  module m3;
//^^^^^^ storage.type.module.sv - meta.macro-definition.sv
  endmodule

`define OPEN_SELECT x[3:
  module m4;
//^^^^^^ storage.type.module.sv - meta.macro-definition.sv
  endmodule

`define OPEN_CONCATENATION {a,
  module m5;
//^^^^^^ storage.type.module.sv - meta.macro-definition.sv
  endmodule

`define OPEN_CASE case (x)
  module m6;
//^^^^^^ storage.type.module.sv - meta.macro-definition.sv
  endmodule

`define OPEN_FUNCTION function void f(
  module m7;
//^^^^^^ storage.type.module.sv - meta.macro-definition.sv
  endmodule

`define OPEN_CLASS class c;
  module m8;
//^^^^^^ storage.type.module.sv - meta.macro-definition.sv
  endmodule

`define OPEN_MACRO_CALL `g(a,
  module m9;
//^^^^^^ storage.type.module.sv - meta.macro-definition.sv
  endmodule

`define AFTER_LINE_COMMENT begin // a comment
  module m10;
//^^^^^^ storage.type.module.sv - meta.macro-definition.sv
  endmodule

`define AFTER_BLOCK_COMMENT begin /* a comment */
  module m11;
//^^^^^^ storage.type.module.sv - meta.macro-definition.sv
  endmodule

`define AFTER_CONTINUATIONS \
  begin \
  x = 1;
  module m12;
//^^^^^^ storage.type.module.sv - meta.macro-definition.sv
  endmodule

`define CLOSED_ON_A_LATER_LINE begin \
  x = 1; \
  end
//^^^ keyword.control.end.sv
  module m13;
//^^^^^^ storage.type.module.sv - meta.macro-definition.sv
  endmodule

`define BLOCK_COMMENT_ACROSS_LINES begin /* a
  module not_a_module; */ end
//^^^^^^ comment.block.sv
//                        ^^^ keyword.control.end.sv
  module m14;
//^^^^^^ storage.type.module.sv - meta.macro-definition.sv
  endmodule

`define STRING_ACROSS_LINES """ a
  module not_a_module; """
//^^^^^^ string.quoted.triple.sv
  module m15;
//^^^^^^ storage.type.module.sv - meta.macro-definition.sv
  endmodule

`define ENCRYPTED `pragma protect data_block
  module m16;
//^^^^^^ storage.type.module.sv - meta.macro-definition.sv
  endmodule

`define CONTINUED_AFTER_LINE_COMMENT x = 1; // a comment \
  y = 2;
//^ meta.macro-definition.sv variable.other.sv
  module m17;
//^^^^^^ storage.type.module.sv - meta.macro-definition.sv
  endmodule
