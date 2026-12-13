// SYNTAX TEST "source-text.sv"

module delayed_capture;
  wire strobe = 1'b1;
  reg [3:0] bus = 4'h9;
  reg [3:0] snapshot;

  initial begin
    snapshot = repeat(5) @(negedge strobe) bus;
//             ^^^^^^ keyword.control.repeat.sv
//                       ^^^^^^^^^^^^^^^^ meta.event-control.sv
  end
endmodule
