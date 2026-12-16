// SYNTAX TEST "source-text.sv"

// Defaults for the first and the last of three macro arguments; the call
// leaves out both, and stops after the second
`define POKE(addr=16'h40, value, note="poke") initial $fdisplay(1, note, addr, value);
module packets ();
`POKE (, 8'h3C)
//<----- entity.name.function.preprocessor.sv
//       ^^^^^ constant.numeric.hex.sv
//            ^ punctuation.section.group.end.sv
endmodule
