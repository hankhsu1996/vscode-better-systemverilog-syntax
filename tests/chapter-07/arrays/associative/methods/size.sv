// SYNTAX TEST "source-text.sv"

module associative_size();

bit seen [ longint ];

initial begin
  seen[ 2'b11 ] = 1;
  seen[ 12'hABC ] = 1;
  $display("%0d", seen.size);
//                     ^^^^ entity.name.function.sv
  seen[ 40 ] = 1;
  $display("%0d", seen.size);
//                     ^^^^ entity.name.function.sv
end

endmodule
