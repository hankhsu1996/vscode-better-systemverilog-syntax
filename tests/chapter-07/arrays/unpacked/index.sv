// SYNTAX TEST "source-text.sv"

module iterator_index();

int ladder[] = { 0, 7, 20, 30, 41 };
int steps[$];

initial begin
  // Keep the rungs that sit at ten times their position.
  steps = ladder.find with ( item.index * 10 == item );
//               ^^^^ entity.name.function.sv
//                    ^^^^ keyword.other.with.sv
//                         ^ punctuation.section.group.begin.sv
//                           ^^^^ variable.other.sv
//                               ^ punctuation.accessor.dot.sv
//                                ^^^^^ entity.name.function.sv
//                                      ^ keyword.operator.arithmetic.sv
//                                        ^^ constant.numeric.integer.sv
//                                           ^^ keyword.operator.comparison.sv
//                                              ^^^^ variable.other.sv
//                                                   ^ punctuation.section.group.end.sv
  $display("%0d %0d %0d", steps[0], steps[1], steps[2]);
end

endmodule
