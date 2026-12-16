// SYNTAX TEST "source-text.sv"

// A module whose header lists only port names declares an inout or a ref
// port in its body (23.2.2.1, A.2.1.2).

module m (p, q);
  inout p;
//^^^^^ storage.modifier.inout.sv
//      ^ variable.other.sv
  ref int q;
//^^^ storage.modifier.ref.sv
//    ^^^ storage.type.built-in.sv
//        ^ variable.other.sv
endmodule
