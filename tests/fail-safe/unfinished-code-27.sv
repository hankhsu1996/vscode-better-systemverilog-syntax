// SYNTAX TEST "source-text.sv"

// An assignment left unfinished after its operator or its control ends where
// the block around it ends, or where the next statement starts. One left
// without its semicolon ends at the keyword of the next item.

module unfinished_assignment;
  initial begin
    a = repeat (2)
  end
//^^^ keyword.control.end.sv - meta.assignments.sv
  initial begin
    a <=
    if (c) b = 1;
//  ^^ keyword.control.if.sv - meta.assignments.sv
    a <= #3
  end
//^^^ keyword.control.end.sv - meta.assignments.sv
  initial x = 1;
//^^^^^^^ keyword.control.initial.sv - meta.seq-block.sv
endmodule

module unfinished_without_semicolon;
  always @(posedge clk)
    a <= b
  always @(posedge clk)
//^^^^^^ keyword.control.always.sv - meta.assignments.sv
    c = d
  initial x = 1;
//^^^^^^^ keyword.control.initial.sv - meta.assignments.sv
  int g = 1
  always_comb h = g;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.assignments.sv
endmodule
