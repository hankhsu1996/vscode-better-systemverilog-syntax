// SYNTAX TEST "source-text.sv"

// A specify block in a module whose port is an interface, read through a modport

interface sample_if;
  logic clk, d, q;
  modport receiver (input clk, d, output q);
endinterface

module sampler (sample_if.receiver bus);
//              ^^^^^^^^^ entity.name.type.interface.sv
//                        ^^^^^^^^ entity.name.type.sv
//                                 ^^^ variable.other.sv
  specify
    $hold(negedge bus.clk, bus.d, 2);
//                         ^^^ variable.other.sv
//                             ^ variable.other.sv
    (negedge bus.clk => (bus.q -: bus.d)) = (1, 2);
//                   ^^ keyword.operator.parallel-path.sv
//                             ^ keyword.operator.polarity.sv
  endspecify
  always_ff @(negedge bus.clk) bus.q <= bus.d;
endmodule
