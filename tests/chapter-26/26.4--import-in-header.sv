// SYNTAX TEST "source-text.sv"

// An import in the header of a module, an interface or a program stands before
// the parameters and the ports, and the header goes on after its ";" (26.4).

module m import p::*, q::t; #(parameter int N = 1) (input t a);
//                        ^ punctuation.terminator.semicolon.sv
//                          ^ meta.module-header.sv
//                                                         ^ meta.module-header.sv
endmodule

interface i
  import p::*;
  (input logic a);
//            ^ meta.list-of-port-declarations.sv - meta.interface-body.sv
endinterface

program g import p::*; (input logic a);
//                                  ^ meta.program-header.sv
endprogram

// An import in an item of a case generate is followed by the label of the next
// item, read as a label.
module n;
  case (W)
    0: import p::*;
    W <= 1: sub u1 (.a(d));
//    ^^ keyword.operator.relational.sv
  endcase
endmodule
