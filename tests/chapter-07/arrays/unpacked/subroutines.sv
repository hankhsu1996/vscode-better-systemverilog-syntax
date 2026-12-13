// SYNTAX TEST "source-text.sv"

module unpacked_arguments;
  task automatic show_lanes(input logic [7:0] lanes [0:3]);
//                                      ^^^^^ meta.dimension.sv
//                                            ^^^^^ variable.other.sv
//                                                  ^^^^^ meta.dimension.sv
    foreach (lanes[n])
      $display("lane %0d holds %h", n, lanes[n]);
  endtask

  initial begin
    logic [7:0] rx [0:3];
    rx[0] = 8'h1f;
    rx[3] = 8'hc4;
    show_lanes(rx);
  end
endmodule
