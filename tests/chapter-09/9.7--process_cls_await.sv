// SYNTAX TEST "source-text.sv"

module lane_runner;
  localparam int LANES = 4;
  process lanes[] = new [LANES];
//^^^^^^^ entity.name.type.sv
//                  ^^^ entity.name.function.sv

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
//      ^^^^^^^^^ storage.modifier.automatic.sv
//                ^^^ storage.type.built-in.sv
        run_lane(id);
      join_none

    wait (lanes[2] != null);
//                    ^^^^ constant.language.null.sv
    lanes[2].await();
//  ^^^^^ variable.other.sv
//        ^ constant.numeric.integer.sv
//           ^^^^^ entity.name.function.sv
    $display("lane 2 has returned");
  end
endmodule
