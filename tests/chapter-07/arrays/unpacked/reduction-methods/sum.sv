// SYNTAX TEST "source-text.sv"

module reduction_sum();

int lengths[] = { 12, 30, 7 };
int total;

initial begin
  total = lengths.sum;
//                ^^^ entity.name.function.sv
  $display("%0d", total);
end

endmodule
