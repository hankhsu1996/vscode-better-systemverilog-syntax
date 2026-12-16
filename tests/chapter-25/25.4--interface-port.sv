// SYNTAX TEST "source-text.sv"

// Two instances of one interface share the clock and reset given to their ports
interface sense_if (input logic tick, input logic rst_n);
//                  ^^^^^ storage.modifier.input.sv
//                        ^^^^^ storage.type.built-in.sv
//                              ^^^^ variable.other.sv
//                                                ^^^^^ variable.other.sv
  logic [11:0] level;
  logic fresh;
endinterface : sense_if

module adc (sense_if s);
//          ^^^^^^^^ entity.name.type.sv
//                   ^ variable.other.sv
  always @(posedge s.tick or negedge s.rst_n)
    if (!s.rst_n) s.fresh <= 0;
    else s.fresh <= 1;
endmodule

module logger(sense_if s_in);
//            ^^^^^^^^ entity.name.type.sv
//                     ^^^^ variable.other.sv
  always @(posedge s_in.tick)
    if (s_in.fresh) $display("level %0d", s_in.level);
endmodule

module rack;
  logic tick = 0, rst_n;
  always #4 tick = ~tick;
  sense_if bay0 (tick, rst_n), bay1 (.tick(tick), .rst_n(rst_n));
//^^^^^^^^ entity.name.type.sv
//         ^^^^ variable.other.sv
//               ^^^^ variable.other.sv
  adc a0 (bay0);
  logger l0 (.s_in(bay0));
  adc a1 (.s(bay1));
endmodule
