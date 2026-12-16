// SYNTAX TEST "source-text.sv"

// Defaults for the first and the last of three macro arguments; the call
// leaves out both, with a comma before the empty last one
`define POKE(addr=16'h40, value, note="poke") initial $fdisplay(1, note, addr, value);
module packets ();
`POKE (, 8'h3C, )
//<----- entity.name.function.preprocessor.sv
//     ^ punctuation.separator.comma.sv
//       ^^^^^ constant.numeric.hex.sv
//            ^ punctuation.separator.comma.sv
endmodule
