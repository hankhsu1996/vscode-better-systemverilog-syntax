// SYNTAX TEST "source-text.sv"

module counter4(tick, cnt);

input tick;
output [3:0] cnt;
logic [3:0] cnt = 0;

always @(posedge tick)
  cnt <= cnt + 1;

endmodule

module bench(tick, cnt, pin_zero, pin_max);

input tick, pin_zero, pin_max;
output [3:0] cnt;
wire [3:0] cnt;

counter4 dut (.*);

always @(pin_max or pin_zero)
  if (!pin_max && !pin_zero)
    release dut.cnt;
//  ^^^^^^^ keyword.control.release.sv
  else if (pin_zero)
    force dut.cnt = 4'h0;
//  ^^^^^ keyword.control.force.sv
  else
    force dut.cnt = 4'hF;
//  ^^^^^ keyword.control.force.sv

endmodule
