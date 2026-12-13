// SYNTAX TEST "source-text.sv"

module attributes_operator();
  logic [15:0] minuend, subtrahend;
  logic [15:0] diff;

  always_comb begin
    diff = minuend - (* impl = "dsp" *) subtrahend;
//                 ^ keyword.operator.arithmetic.sv
//                   ^^^^^^^^^^^^^^^^^^ meta.attribute-instance.sv
//                   ^^ punctuation.definition.attribute.begin.sv
//                      ^^^^ entity.other.attribute-name.sv
//                           ^ keyword.operator.assignment.sv
//                             ^^^^^ string.quoted.double.sv
//                                   ^^ punctuation.definition.attribute.end.sv
  end
endmodule
