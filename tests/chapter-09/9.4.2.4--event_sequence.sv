// SYNTAX TEST "source-text.sv"

module handshake_watch;
  logic clk = 0;
  logic req = 0;
  logic ack = 0;
  logic seen = 0;

  sequence req_then_ack;
    @(negedge clk) req ##2 ack;
  endsequence

  always #5 clk = ~clk;

  initial begin
    fork
      begin
        #3 req = 1;
        #20 ack = 1;
        #15 req = 0;
      end
      begin
        @req_then_ack seen = 1;
//      ^ punctuation.definition.event.sv
//       ^^^^^^^^^^^^ variable.other.sv
        $display("handshake done at %0t", $time);
      end
    join
  end
endmodule
