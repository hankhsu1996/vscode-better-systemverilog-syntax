// SYNTAX TEST "source-text.sv"

module sampled_copy;
  wire sample_clk = 1;
  reg [3:0] d = 4'h9;
  reg [3:0] q = 0;

  initial begin
    q = @(negedge sample_clk) d;
//      ^^^^^^^^^^^^^^^^^^^^^ meta.event-control.sv
//        ^^^^^^^ keyword.other.negedge.sv
//                            ^ variable.other.sv
  end
endmodule
