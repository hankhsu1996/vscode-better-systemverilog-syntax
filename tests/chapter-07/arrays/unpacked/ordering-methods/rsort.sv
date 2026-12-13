// SYNTAX TEST "source-text.sv"

module ordering_rsort();

shortint ages[] = { 37, 12, 64, 25, 12 };

initial begin
  ages.rsort;
//     ^^^^^ entity.name.function.sv
  $display("oldest %0d, youngest %0d", ages[0], ages[4]);
end

endmodule
