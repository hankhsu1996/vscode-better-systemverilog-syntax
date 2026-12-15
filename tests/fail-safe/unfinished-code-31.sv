// SYNTAX TEST "source-text.sv"

// A UDP left unfinished ends where the code after it starts: a header without
// its ";" at a port declaration, a list of ports without its ")" at the table,
// the value of an output without its ";" at the next declaration, an edge
// without its ")" at the next row, a table without endtable at endprimitive,
// and a UDP without endprimitive at the next design element. The value of a
// port in a module's header also ends at the next port.

  primitive no_semicolon (y, a)
    output y;
//  ^^^^^^ storage.modifier.output.sv - meta.udp-header.sv
    input a;
    table
      0 : 1 ;
    endtable
  endprimitive

  primitive open_ports (y, a
    output y;
    input a;
    table
//  ^^^^^ storage.type.table.sv - meta.list-of-port-declarations.sv
      0 : 1 ;
//    ^ constant.numeric.level-symbol.sv
    endtable
  endprimitive
//^^^^^^^^^^^^ storage.type.primitive.sv

  primitive open_value (q, t);
    output reg q =
    input t;
//  ^^^^^ storage.modifier.input.sv - meta.constant-expression.sv
    table
      r : 0 : 1 ;
    endtable
  endprimitive

  module open_port_value (input int a =
    input int b);
//  ^^^^^ storage.modifier.input.sv - meta.constant-expression.sv
  endmodule

  primitive open_edge (q, clk);
    output q;
    reg q;
    input clk;
    table
      (01 : ? : 1 ;
      f : ? : 0 ;
//    ^ constant.numeric.edge-symbol.sv - meta.edge-indicator.sv
    endtable
  endprimitive

  primitive no_endtable (y, a);
    output y;
    input a;
    table
      0 : 1 ;
  endprimitive
//^^^^^^^^^^^^ storage.type.primitive.sv - meta.state-table.sv

  primitive no_endprimitive (y, a);
    output y;
    input a;
    table
      0 : 1 ;
    endtable
  module after;
//^^^^^^ storage.type.module.sv - meta.udp-declaration.sv
  endmodule
