// SYNTAX TEST "source-text.sv"

module lane_runner;
  localparam int LANES = 4;
  process lanes[] = new [LANES];

  task automatic run_lane(int slot);
    lanes[slot] = process::self();
    repeat (slot + 2) #5;
    $display("lane %0d done", slot);
  endtask

  initial begin
    foreach (lanes[n])
      fork
        automatic int id = n;
        run_lane(id);
      join_none

    wait (lanes[2] != null);
    lanes[2].await();
    #12;
    if (lanes[3].status == process::WAITING)
//                         ^^^^^^^ entity.name.namespace.sv
//                                ^^ punctuation.separator.scope-resolution.sv
//                                  ^^^^^^^ variable.other.constant.sv
      lanes[3].kill();
//             ^^^^ entity.name.function.sv
  end
endmodule
