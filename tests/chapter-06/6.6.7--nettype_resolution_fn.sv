// SYNTAX TEST "source-text.sv"

module nettype_resolution_fn();
  // The net carries the mean of every value driven onto it.
  function automatic real mean_of (input real values[]);
    real total = 0.0;
    foreach (values[n])
      total += values[n];
    return values.size() ? total / values.size() : 0.0;
  endfunction

  nettype real averaged with mean_of;
//^^^^^^^ keyword.control.nettype.sv
//        ^^^^ storage.type.built-in.sv
//             ^^^^^^^^ entity.name.type.sv
//                      ^^^^ keyword.other.with.sv
//                           ^^^^^^^ entity.name.function.sv
//                                  ^ punctuation.terminator.semicolon.sv
endmodule
