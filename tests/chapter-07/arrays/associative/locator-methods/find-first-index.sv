// SYNTAX TEST "source-text.sv"

module locator_find_first_index();

string stops[] = { "quay", "mill", "depot", "mill" };
int at[$];
//     ^ constant.numeric.dollar.sv

initial begin
  at = stops.find_first_index with ( item == "mill" );
//           ^^^^^^^^^^^^^^^^ entity.name.function.sv
//                            ^^^^ keyword.other.with.sv
//                                 ^ punctuation.section.group.begin.sv
//                                   ^^^^ variable.other.sv
//                                        ^^ keyword.operator.comparison.sv
//                                           ^^^^^^ string.quoted.double.sv
//                                                  ^ punctuation.section.group.end.sv
  $display("first mill is stop %0d", at[0]);
end

endmodule
