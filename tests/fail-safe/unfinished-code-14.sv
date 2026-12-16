// SYNTAX TEST "source-text.sv"

// A timeunit or timeprecision left without its semicolon ends at the next
// thing that cannot be part of its time literals.

module m;
  timeunit 10ns
  logic ready;
//^^^^^ storage.type.built-in.sv
//      ^^^^^ variable.other.sv
  timeprecision 1ps /
  assign ready = 1;
//^^^^^^ keyword.control.assign.sv
  timeunit
endmodule
//<--------- storage.type.module.sv

package p;
  timeunit 1us
endpackage
//<---------- storage.type.package.sv
