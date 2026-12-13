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
//               ^^^^ variable.other.sv
//                    ^ keyword.operator.assignment.sv
//                      ^ constant.numeric.integer.sv
  $display("tail=%0d", tail);
  $display("mid=%0d", mid);
  $display("head=%0d", head);
end

endmodule
