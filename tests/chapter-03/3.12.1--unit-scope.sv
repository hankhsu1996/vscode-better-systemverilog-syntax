// SYNTAX TEST "source-text.sv"

// $unit names the compilation-unit scope before a scope resolution operator
// (3.12.1, A.9.3), and $root the top of the hierarchy. Neither is a system
// task or function.

module m;
  initial begin
    w = $unit::k;
//      ^^^^^ entity.name.namespace.sv
//           ^^ punctuation.separator.scope-resolution.sv
    $unit::f(w);
//  ^^^^^ entity.name.namespace.sv
//       ^^ punctuation.separator.scope-resolution.sv
    $root.top.x = 1;
//  ^^^^^ variable.language.root.sv
  end
endmodule
