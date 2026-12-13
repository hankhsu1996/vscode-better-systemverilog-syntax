// SYNTAX TEST "source-text.sv"

module unpacked_assignments;
  byte history [1:4];
//             ^^^^^ meta.dimension.sv
  byte snapshot [3:0];
//              ^^^^^ meta.dimension.sv

  initial begin
    history[1] = 8;
    history[4] = -2;
    snapshot = history;
//  ^^^^^^^^ variable.other.sv
//           ^ keyword.operator.assignment.sv
//             ^^^^^^^ variable.other.sv
    $display("oldest %0d, newest %0d", snapshot[3], snapshot[0]);
  end
endmodule
