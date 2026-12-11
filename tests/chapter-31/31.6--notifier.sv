// SYNTAX TEST "source-text.sv"

// A timing check may name a notifier after its limits, which a violation
// toggles (31.6, A.7.5.1).

module m;
  specify
    $setup(d, posedge clk, 2, ntfr);
//                          ^ punctuation.separator.comma.sv
//                            ^^^^ variable.other.sv
    $period(posedge clk, 10, ntfr);
//                         ^ punctuation.separator.comma.sv
//                           ^^^^ variable.other.sv
    $nochange(posedge clk, d, 0, 0, ntfr);
//                                ^ punctuation.separator.comma.sv
//                                  ^^^^ variable.other.sv
  endspecify
endmodule
