// SYNTAX TEST "source-text.sv"

// A variable declared in the head of a for loop may say var before its type
// (12.7.1, A.6.8).

module m;
  initial for (var int i = 0, j = 1; i < 4; i++) x = i;
//             ^^^ storage.modifier.var.sv
//                 ^^^ storage.type.built-in.sv
endmodule
