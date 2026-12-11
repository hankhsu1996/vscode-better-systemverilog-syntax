// SYNTAX TEST "source-text.sv"

// An imported subroutine may name its C function before an equals sign, after
// the property context or pure (35.5.4, A.2.6).

  import "DPI-C" c_add = function int add(int a);
//               ^^^^^ variable.other.sv
//                     ^ keyword.operator.assignment.sv
  import "DPI-C" context c_wait = task wait_for(int n);
//               ^^^^^^^ storage.modifier.context.sv
//                              ^ keyword.operator.assignment.sv
  import "DPI-C" pure function int sq(int a);
//               ^^^^ storage.modifier.pure.sv
