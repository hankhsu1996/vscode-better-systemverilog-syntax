// SYNTAX TEST "source-text.sv"

module bench;
  int unsigned seed;

  initial begin
    if (!$value$plusargs("SEED=%h", seed))
//       ^^^^^^^^^^^^^^^ entity.name.function.sv
//                       ^^^^^^^^^ string.quoted.double.sv
//                                  ^^^^ variable.other.sv
      seed = 32'hcafe;
    else
      $display("seed %h from the command line", seed);
  end
endmodule
