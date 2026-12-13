// SYNTAX TEST "source-text.sv"

`timescale 1 us / 10 ns
//<---------- keyword.control.timescale.sv
//         ^ constant.numeric.integer.sv
//           ^^ constant.numeric.time-unit.sv
//              ^ punctuation.separator.slash.sv
//                ^^ constant.numeric.integer.sv
//                   ^^ constant.numeric.time-unit.sv
module blink;
  localparam realtime Half = 0.25;
  bit led;
  initial led = 0;
  always #Half led = !led;
endmodule
