// SYNTAX TEST "source-text.sv"

// The ";" that ends the header of a function is a terminator, as it is for a
// task (13.3, 13.4).

module m;
  function int f;
//              ^ punctuation.terminator.semicolon.sv
    return 1;
  endfunction
  task t;
//      ^ punctuation.terminator.semicolon.sv
  endtask
endmodule
