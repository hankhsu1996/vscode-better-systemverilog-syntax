// SYNTAX TEST "source-text.sv"

module array_addressing_sim;
  bit [15:0] frame [0:63][0:7];
  bit [15:0] pixel;

  initial begin
    frame[40][6] = 16'hbeef;
//       ^^^^ meta.dimension.sv
//           ^^^ meta.dimension.sv
    pixel = frame[40][6];
//               ^^^^ meta.dimension.sv
//                   ^^^ meta.dimension.sv
    if (pixel != 16'hbeef) $error("read back %h", pixel);
  end
endmodule
