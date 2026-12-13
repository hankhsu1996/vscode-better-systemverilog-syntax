// SYNTAX TEST "source-text.sv"

module hold_reg(out_v, in_v, tick, pin_hi, pin_lo);

output out_v;
input in_v, tick;
input pin_hi, pin_lo;
logic out_v;

always @(negedge tick)
  out_v <= in_v;
//^^^^^ variable.other.sv
//      ^^ keyword.operator.assignment.sv
//         ^^^^ variable.other.sv

always @(pin_lo or pin_hi)
  if (!(pin_hi || pin_lo))
    deassign out_v;
//  ^^^^^^^^ keyword.control.deassign.sv
//           ^^^^^ variable.other.sv
  else if (pin_hi)
    assign out_v = 1;
//  ^^^^^^ keyword.control.assign.sv
//         ^^^^^ variable.other.sv
//               ^ keyword.operator.assignment.sv
//                 ^ constant.numeric.integer.sv
  else
    assign out_v = 0;
//  ^^^^^^ keyword.control.assign.sv
//         ^^^^^ variable.other.sv
//               ^ keyword.operator.assignment.sv
//                 ^ constant.numeric.integer.sv

endmodule
