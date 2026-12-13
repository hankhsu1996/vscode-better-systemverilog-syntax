// SYNTAX TEST "source-text.sv"

module locator_find();

string stops[] = { "quay", "mill", "depot", "mill" };
string picked[$];

initial begin
  picked = stops.find with ( item == "mill" );
//               ^^^^ entity.name.function.sv
//                    ^^^^ keyword.other.with.sv
//                         ^ punctuation.section.group.begin.sv
//                           ^^^^ variable.other.sv
//                                ^^ keyword.operator.comparison.sv
//                                   ^^^^^^ string.quoted.double.sv
//                                          ^ punctuation.section.group.end.sv
  $display("%0d of %0d stops", picked.size, stops.size);
end

endmodule
