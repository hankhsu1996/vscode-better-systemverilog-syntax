// SYNTAX TEST "source-text.sv"

module attributes_conditional();
  logic use_alt;
  logic [3:0] main_val, alt_val, out_sel;

  always_comb begin
    out_sel = use_alt ? (* glitch_free *) alt_val : main_val;
//                    ^ keyword.operator.ternary.sv
//                      ^^^^^^^^^^^^^^^^^ meta.attribute-instance.sv
//                      ^^ punctuation.definition.attribute.begin.sv
//                         ^^^^^^^^^^^ entity.other.attribute-name.sv
//                                     ^^ punctuation.definition.attribute.end.sv
//                                        ^^^^^^^ variable.other.sv
//                                                ^ punctuation.separator.colon.sv
  end
endmodule
