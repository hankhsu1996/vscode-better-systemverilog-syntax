// SYNTAX TEST "source-text.sv"

module ordering_sort();

shortint ages[] = { 37, 12, 64, 25, 12 };

initial begin
  ages.sort;
//     ^^^^ entity.name.function.sv
  $display("youngest %0d, oldest %0d", ages[0], ages[4]);
end

endmodule
