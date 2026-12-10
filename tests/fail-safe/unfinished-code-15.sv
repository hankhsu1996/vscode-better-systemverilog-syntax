// SYNTAX TEST "source-text.sv"

// A system task call, a cycle delay or an event expression left without its
// closing parenthesis ends at the end of the enclosing block.

module m;
  initial begin
    $display("ready", count
  end
//^^^ keyword.control.end.sv - meta.system-tf-call.sv
  initial begin
    ##(n + 1
  end
//^^^ keyword.control.end.sv
  initial begin
    @((posedge clk or rst
  end
//^^^ keyword.control.end.sv - meta.event-control.sv
  initial $finish(0
endmodule
//<--------- storage.type.module.sv
