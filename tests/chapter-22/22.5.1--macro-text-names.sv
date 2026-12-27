// SYNTAX TEST "source-text.sv"

// The text of a macro is any fragment of source (22.5.1), so a name in it
// reads as the same name reads outside a macro, as a subroutine, a package, a
// type or the type of an instance. A name that is none of these stays a
// variable.

`define CALL(id) \
  report(id); \
//^^^^^^ meta.tf-call.sv entity.name.function.sv
  report (id); \
//^^^^^^ meta.tf-call.sv entity.name.function.sv
  obj.report(id);
//^^^ variable.other.sv
//    ^^^^^^ entity.name.function.sv

`define SCOPED_CALL(id) pkg::report(id);
//                      ^^^ entity.name.namespace.sv
//                           ^^^^^^ entity.name.function.sv

`define DECLARE(n) my_t n;
//                 ^^^^ entity.name.type.sv

`define INSTANCE child u_child (.a(x));
//               ^^^^^ entity.name.type.sv
//                     ^^^^^^^ variable.other.sv
//                               ^ meta.named-port-connection.sv variable.parameter.sv

// A name alone before a backslash may be an operand of an expression split
// across lines or the type of an instance. Macros split expressions far more
// often, so it is read as an operand, also inside a parenthesis, which may
// hold any fragment of source.
`define MAX(a, b) ((a) > (b) ? \
  a \
//^ variable.other.sv - entity.name.type.sv
  : b)
//  ^ variable.other.sv - meta.data-declaration-or-module-instantiation.sv

`define ASSIGN y = b;
//             ^ variable.other.sv
//                 ^ variable.other.sv

// The newline that ends the macro text is no newline where the macro is used,
// so a name alone on the last line is followed by what follows the macro
`define LAST_LINE \
  x = 1; \
  last
//^^^^ variable.other.sv - entity.name.type.sv

`define LAST_LINE_AT_COLUMN_0 a + \
b
//<- variable.other.sv - entity.name.type.sv

// It is read as the same name on the line of the `define is
`define LAST_LINE_TYPE \
  my_t
//^^^^ entity.name.type.sv - meta.data-declaration-or-module-instantiation.sv
  module after_macros;
//^^^^^^ storage.type.module.sv - meta.macro-definition.sv
  endmodule
