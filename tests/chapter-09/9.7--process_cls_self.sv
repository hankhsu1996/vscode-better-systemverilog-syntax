// SYNTAX TEST "source-text.sv"

module lane_runner;
  localparam int LANES = 4;
  process lanes[] = new [LANES];

  task automatic run_lane(int slot);
    lanes[slot] = process::self();
//                ^^^^^^^ entity.name.namespace.sv
//                       ^^ punctuation.separator.scope-resolution.sv
//                         ^^^^ entity.name.function.sv
    repeat (slot + 2) #5;
    $display("lane %0d done", slot);
  endtask

  initial begin
    foreach (lanes[n])
      fork
        automatic int id = n;
        run_lane(id);
      join_none
  end
endmodule
