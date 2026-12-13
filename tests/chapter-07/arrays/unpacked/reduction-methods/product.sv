// SYNTAX TEST "source-text.sv"

module reduction_product();

int dims[] = { 3, 5, 2 };
int volume;

initial begin
  volume = dims.product;
//              ^^^^^^^ entity.name.function.sv
  $display("%0d", volume);
end

endmodule
