// SYNTAX TEST "source-text.sv"

`timescale 10 ps / 100 fs

module stamp;
  initial begin
    $timeformat(-6, 3, "us", 12);
//  ^^^^^^^^^^^ entity.name.function.sv
//               ^ constant.numeric.integer.sv
//                  ^ constant.numeric.integer.sv
//                     ^^^^ string.quoted.double.sv
//                           ^^ constant.numeric.integer.sv
    #2500 $display("now %t", $realtime);
  end
endmodule
