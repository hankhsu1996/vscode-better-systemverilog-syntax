// SYNTAX TEST "source-text.sv"

module chained_assign;

int head, mid, tail;

initial begin
  head = (mid = (tail = 9) * 2);
//^^^^ variable.other.sv
//     ^ keyword.operator.assignment.sv
//       ^^^^^^^^^^^^^^^^^^^^^^ meta.parenthesis.sv
//        ^^^ variable.other.sv
//            ^ keyword.operator.assignment.sv
//              ^^^^^^^^^^ meta.parenthesis.sv meta.parenthesis.sv
end

endmodule
