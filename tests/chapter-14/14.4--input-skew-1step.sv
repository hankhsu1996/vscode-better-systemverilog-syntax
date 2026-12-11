// SYNTAX TEST "source-text.sv"

// The skew of a clocking block input may be 1step, which samples in the
// step before the clock event (14.4, A.6.11).

module m;
  clocking cb @(posedge clk);
    default input #1step output #2;
//                 ^^^^^ constant.numeric.1step.sv
  endclocking
endmodule
