// SYNTAX TEST "source-text.sv"

module attributes_variable();
  (* ram_style=2 *)  logic [31:0] mem_word;
//^^^^^^^^^^^^^^^^^ meta.attribute-instance.sv
//^^ punctuation.definition.attribute.begin.sv
//   ^^^^^^^^^ entity.other.attribute-name.sv
//            ^ keyword.operator.assignment.sv
//             ^ constant.numeric.integer.sv
//               ^^ punctuation.definition.attribute.end.sv
  (* async_reg *)    logic        sync_ff;
//^^^^^^^^^^^^^^^ meta.attribute-instance.sv
//^^ punctuation.definition.attribute.begin.sv
//   ^^^^^^^^^ entity.other.attribute-name.sv
//             ^^ punctuation.definition.attribute.end.sv
//                   ^^^^^ storage.type.built-in.sv
  (* max_fanout=8 *) logic [3:0]  grant;
//^^^^^^^^^^^^^^^^^^ meta.attribute-instance.sv
//^^ punctuation.definition.attribute.begin.sv
//   ^^^^^^^^^^ entity.other.attribute-name.sv
//             ^ keyword.operator.assignment.sv
//              ^ constant.numeric.integer.sv
//                ^^ punctuation.definition.attribute.end.sv
endmodule
