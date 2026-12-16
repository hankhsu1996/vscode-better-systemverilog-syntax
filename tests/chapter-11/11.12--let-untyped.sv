// SYNTAX TEST "source-text.sv"

// A formal argument of let may be untyped (11.12, A.2.12).

module m;
  let add(untyped a, int b) = a + b;
//        ^^^^^^^ storage.type.built-in.sv
//                ^ variable.other.sv
endmodule
