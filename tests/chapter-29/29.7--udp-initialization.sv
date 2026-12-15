// SYNTAX TEST "source-text.sv"

// The initial statement of a sequential UDP gives the output its value when
// simulation starts, as a one-bit literal or as 0 or 1.

  primitive set_on_rise (q, clk);
    output q;
    reg q;
    input clk;
    initial q = 1'bx;
//  ^^^^^^^ meta.udp-body.sv keyword.control.initial.sv
//          ^ variable.other.sv
//            ^ keyword.operator.assignment.sv
//              ^^^^ constant.numeric.binary.sv
//                  ^ punctuation.terminator.semicolon.sv
    table
      r : ? : 1 ;
//    ^ constant.numeric.edge-symbol.sv
    endtable
  endprimitive

  primitive clear_on_rise (q, clk);
    output q;
    reg q;
    input clk;
    initial q = 1;
//  ^^^^^^^ keyword.control.initial.sv
//              ^ constant.numeric.integer.sv
    table
      r : ? : 0 ;
    endtable
  endprimitive
