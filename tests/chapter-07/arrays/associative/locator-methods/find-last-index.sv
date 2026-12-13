// SYNTAX TEST "source-text.sv"

module locator_find_last_index();

string stops[] = { "quay", "mill", "depot", "mill" };
int at[$];

initial begin
  at = stops.find_last_index with ( item == "mill" );
//           ^^^^^^^^^^^^^^^ entity.name.function.sv
//                           ^^^^ keyword.other.with.sv
//                                ^ punctuation.section.group.begin.sv
//                                  ^^^^ variable.other.sv
//                                       ^^ keyword.operator.comparison.sv
//                                          ^^^^^^ string.quoted.double.sv
//                                                 ^ punctuation.section.group.end.sv
  $display("last mill is stop %0d", at[0]);
end

endmodule
