// SYNTAX TEST "source-text.sv"

module associative_num();

bit seen [ longint ];

initial begin
  seen[ 2'b11 ] = 1;
  $display("%0d", seen.num);
//                     ^^^ entity.name.function.sv
  seen[ 12'hABC ] = 1;
  $display("%0d", seen.num);
//                     ^^^ entity.name.function.sv
  seen[ 40 ] = 1;
  $display("%0d", seen.num);
//                     ^^^ entity.name.function.sv
  seen.delete();
  $display("%0d", seen.num);
//                     ^^^ entity.name.function.sv
end

endmodule
