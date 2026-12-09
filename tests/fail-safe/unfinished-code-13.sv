// SYNTAX TEST "source-text.sv"

// A keyword that the standard always follows with a parenthesis, typed before
// its parenthesis, ends at the next thing that is not one. Its parenthesis
// left open ends at the end of the enclosing block.

module m;
  initial begin
    while
    x = 1;
//  ^ variable.other.sv - meta.loop-statement.sv
//    ^ keyword.operator.assignment.sv
    if (a &&
  end
//^^^ keyword.control.end.sv - meta.conditional-statement.sv
  initial begin
    case
    y = 1;
//    ^ keyword.operator.assignment.sv
    endcase
//  ^^^^^^^ keyword.control.endcase.sv
  end
//^^^ keyword.control.end.sv
  specify
    $setup (d, posedge clk, 1)
    specparam t = 1;
//  ^^^^^^^^^ storage.modifier.specparam.sv - meta.setup-timing-check.sv
  endspecify
  // A parenthesis holding a property, left open, ends at the next statement
  assert property (a |->
  assign z = 1;
//^^^^^^ keyword.control.assign.sv
  initial begin
    assert property ((a) |-> (b
  end
//^^^ keyword.control.end.sv - meta.sequence-expr-parenthesis.sv
endmodule
//<--------- storage.type.module.sv

// A block event left open ends at its semicolon
covergroup cg @@(begin f;
  cp : coverpoint v;
//     ^^^^^^^^^^ storage.type.coverpoint.sv
endgroup
