// SYNTAX TEST "source-text.sv"

// The genvar keyword has one scope, in a genvar declaration (LRM A.2.1.3) and in
// the genvar_initialization of a loop generate construct (LRM A.4.2)
module m;
  genvar i;
//^^^^^^ meta.genvar-declaration.sv storage.modifier.genvar.sv
//       ^ variable.other.sv
  for (genvar j = 0; j < 4; j++) begin : g
//     ^^^^^^ storage.modifier.genvar.sv
//            ^ variable.other.sv
  end
  generate
    for (genvar k = 0; k < 4; k++) begin : h
//       ^^^^^^ meta.generate-region.sv storage.modifier.genvar.sv
//              ^ variable.other.sv
    end
  endgenerate
  for (i = 0; i < 4; i++) begin : l
//     ^ variable.other.sv
  end
endmodule

interface ifc;
  for (genvar j = 0; j < 4; j++) begin : g
//     ^^^^^^ storage.modifier.genvar.sv
  end
endinterface

program p;
  for (genvar j = 0; j < 4; j++) begin : g
//     ^^^^^^ storage.modifier.genvar.sv
  end
endprogram

checker c;
  for (genvar j = 0; j < 4; j++) begin : g
//     ^^^^^^ storage.modifier.genvar.sv
  end
endchecker
