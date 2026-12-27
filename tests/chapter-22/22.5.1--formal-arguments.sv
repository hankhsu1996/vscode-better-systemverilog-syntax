// SYNTAX TEST "source-text.sv"

// The list of formal arguments follows the name of a macro with no white space
// between (22.5.1). A default text is a fragment of source like the text of the
// macro, so it may hold parentheses and reads as the same code reads outside a
// macro.

`define CALL_DEFAULT(a=f(1), b) a
//                   ^ variable.other.sv
//                     ^ meta.macro-definition-arguments.sv meta.tf-call.sv entity.name.function.sv
//                           ^ meta.macro-definition-arguments.sv variable.other.sv
//                            ^ punctuation.section.group.end.sv - meta.macro-definition-arguments.sv

`define SCOPED_DEFAULT(a=pkg::X) a
//                       ^^^ meta.macro-definition-arguments.sv entity.name.namespace.sv

// A parenthesis after white space starts the macro text
`define PARENTHESIZED (report(x))
//                    ^ meta.parenthesis.sv punctuation.section.group.begin.sv
//                     ^^^^^^ meta.tf-call.sv entity.name.function.sv

// A list left open ends with the macro text
`define OPEN_LIST(a, b
  module after_open_list;
//^^^^^^ storage.type.module.sv - meta.macro-definition.sv
  endmodule
