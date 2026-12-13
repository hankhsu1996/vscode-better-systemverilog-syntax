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

    wait (lanes[1] != null);
    lanes[1].suspend();
//           ^^^^^^^ entity.name.function.sv
    #40 lanes[1].resume();
//               ^^^^^^ entity.name.function.sv
    lanes[1].await();
//           ^^^^^ entity.name.function.sv
    if (lanes[0].status == process::WAITING)
      lanes[0].kill();
  end
endmodule
