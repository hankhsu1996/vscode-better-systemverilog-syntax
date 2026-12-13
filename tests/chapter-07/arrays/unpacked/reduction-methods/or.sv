// SYNTAX TEST "source-text.sv"

module reduction_or();

bit [7:0] flags[] = { 8'h01, 8'h10, 8'h04 };
bit [7:0] merged;

initial begin
  merged = flags.or;
//               ^^ entity.name.function.sv
  $display("%h", merged);
end

endmodule
