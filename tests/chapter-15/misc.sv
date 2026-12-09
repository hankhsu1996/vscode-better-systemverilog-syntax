// SYNTAX TEST "source-text.sv"

// A wait_order whose parenthesis starts on a later line keeps its parenthesis
module wait_order_paren_on_next_line;
  initial begin
    wait_order
//  ^^^^^^^^^^ keyword.control.wait_order.sv
      (a, b);
//    ^ punctuation.section.group.begin.sv
//         ^ punctuation.section.group.end.sv
    x = 1;
//    ^ keyword.operator.assignment.sv
  end
endmodule
