// SYNTAX TEST "source-text.sv"

module locator_find_last();

string stops[] = { "quay", "mill", "depot", "mill" };
string picked[$];

initial begin
  picked = stops.find_last with ( item == "mill" );
//               ^^^^^^^^^ entity.name.function.sv
//                         ^^^^ keyword.other.with.sv
//                              ^ punctuation.section.group.begin.sv
//                                ^^^^ variable.other.sv
//                                     ^^ keyword.operator.comparison.sv
//                                        ^^^^^^ string.quoted.double.sv
//                                               ^ punctuation.section.group.end.sv
  $display("%0d match: %s", picked.size, picked[0]);
end

endmodule
