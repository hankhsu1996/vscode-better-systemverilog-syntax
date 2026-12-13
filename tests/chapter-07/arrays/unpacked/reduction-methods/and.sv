// SYNTAX TEST "source-text.sv"

module reduction_and();

bit [3:0] masks[] = { 4'b1110, 4'b0111, 4'b1111 };
bit [3:0] common;

initial begin
  common = masks.and;
//               ^^^ entity.name.function.sv
  $display("%b", common);
end

endmodule
