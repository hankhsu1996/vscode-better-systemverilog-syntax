// SYNTAX TEST "source-text.sv"

module array_addressing;
  bit [15:0] frame [0:63][0:7];
  bit [15:0] pixel;

  initial begin
    pixel = frame[40][6];
//               ^^^^ meta.dimension.sv
//                   ^^^ meta.dimension.sv
  end
endmodule
