// SYNTAX TEST "source-text.sv"

// The name of a text macro is an identifier, so it may be escaped (22.5.1). Its
// list of formal arguments follows the white space that ends the name, and a
// parenthesis after more white space starts the macro text.

`define \add$one (a) a + 1
//      ^^^^^^^^ entity.name.function.preprocessor.sv
//                ^ meta.macro-definition-arguments.sv variable.other.sv
//                   ^ meta.macro-definition.sv variable.other.sv

`define \parenthesized  (report(x))
//                      ^ meta.parenthesis.sv punctuation.section.group.begin.sv

module m;
  assign y = `\add$one (b);
//           ^^^^^^^^^ meta.preprocessor.text-macro-usage.sv entity.name.function.preprocessor.sv
//                      ^ variable.other.sv - meta.tf-call.sv
  assign z = `\parenthesized ;
//           ^^^^^^^^^^^^^^^ entity.name.function.preprocessor.sv
endmodule

`ifdef \add$one
//     ^^^^^^^^ entity.name.function.preprocessor.sv
`elsif \parenthesized
//     ^^^^^^^^^^^^^^ entity.name.function.preprocessor.sv
`endif
`ifndef \add$one
//      ^^^^^^^^ entity.name.function.preprocessor.sv
`endif
`undef \add$one
//     ^^^^^^^^ entity.name.function.preprocessor.sv
