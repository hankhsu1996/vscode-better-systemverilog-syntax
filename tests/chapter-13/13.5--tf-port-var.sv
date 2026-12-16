// SYNTAX TEST "source-text.sv"

// A port of a subroutine may say var before its type, after a direction such
// as const ref (13.5, A.2.7).

  function void f(var int x, const ref var int y);
//                ^^^ storage.modifier.var.sv
//                    ^^^ storage.type.built-in.sv
//                         ^ punctuation.separator.comma.sv
//                           ^^^^^ storage.modifier.const.sv
//                                 ^^^ storage.modifier.ref.sv
//                                     ^^^ storage.modifier.var.sv
  endfunction
