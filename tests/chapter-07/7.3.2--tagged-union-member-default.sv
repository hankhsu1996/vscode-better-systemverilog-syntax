// SYNTAX TEST "source-text.sv"

// The syntax gives a member of a tagged union the default value a structure
// member may have (A.2.2.1), though 7.2.2 grants it to structures only.

  typedef union tagged { int a = 1; void none; } u_t;
//                             ^ keyword.operator.assignment.sv
//                               ^ meta.constant-expression.sv constant.numeric.integer.sv
//                                       ^^^^ variable.other.constant.sv - meta.constant-expression.sv
