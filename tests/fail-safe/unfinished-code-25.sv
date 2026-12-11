// SYNTAX TEST "source-text.sv"

// A named connection ends after its parentheses, so a name typed after it,
// before the closing parenthesis, is not read as the name of the connection

module unfinished_named_parameter;
  fifo #(.depth(8) u_fifo ();
//                 ^^^^^^ - variable.parameter.sv
endmodule

module unfinished_named_port;
  sub u_sub (.a(x) b
//                 ^ - variable.parameter.sv
endmodule

module unfinished_named_argument;
  initial f(.a(1) b
//                ^ - variable.parameter.sv
endmodule

module unfinished_explicit_port (.a(x) b
//                                     ^ - meta.port.sv
);
endmodule

interface unfinished_modport_port;
  modport mp (input .a(x) b
//                        ^ - meta.modport-simple-port.sv
  );
endinterface
