// SYNTAX TEST "source-text.sv"

// The name of an attribute may start on the line after the "(*"
module attribute_on_next_line;
  (*
//^^ punctuation.definition.attribute.begin.sv
    keep, weight = 2 *) logic v;
//  ^^^^ entity.other.attribute-name.sv
//        ^^^^^^ entity.other.attribute-name.sv
//               ^ keyword.operator.assignment.sv
//                   ^^ punctuation.definition.attribute.end.sv
endmodule
