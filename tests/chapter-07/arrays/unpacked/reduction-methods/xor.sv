// SYNTAX TEST "source-text.sv"

module reduction_xor();

byte unsigned parts[] = { 8'hA5, 8'h0F, 8'h33 };
byte unsigned parity;

initial begin
  parity = parts.xor;
//               ^^^ entity.name.function.sv
  $display("%h", parity);
end

endmodule
