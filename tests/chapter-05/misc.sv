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

// A name that starts with a keyword is one name, also as the operand of "@",
// "#" and "##"
module names_starting_with_keywords(input logic edge_clk);
  clocking cb @edge_clk;
//            ^ meta.clocking-event.sv punctuation.definition.event.sv
//             ^^^^^^^^ meta.clocking-event.sv variable.other.sv
    output q;
  endclocking
  initial begin
    @wait_ev;
//   ^^^^^^^ meta.event-control.sv variable.other.sv
    #wait_t;
//   ^^^^^^ meta.delay.sv variable.other.sv
    cb.q <= ##wait_n d;
//            ^^^^^^ variable.other.sv
//                   ^ variable.other.sv
  end
endmodule
