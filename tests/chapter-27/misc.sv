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

// A generate construct whose parenthesis starts on a later line keeps its
// parenthesis, and ends at the parenthesis that closes it
module generate_paren_on_next_line;
  for
//^^^ keyword.control.for.sv
    (genvar i = 0; i < 4; i++) begin : g
//  ^ meta.for.sv punctuation.section.group.begin.sv
//   ^^^^^^ meta.for.sv storage.modifier.genvar.sv
//                           ^ meta.for.sv punctuation.section.group.end.sv
  end
  if
//^^ keyword.control.if.sv
    (P) begin : h
//  ^ punctuation.section.group.begin.sv - meta.parenthesis.sv
//    ^ punctuation.section.group.end.sv - meta.parenthesis.sv
  end
  case
//^^^^ keyword.control.case.sv
    (P)
//  ^ punctuation.section.group.begin.sv - meta.parenthesis.sv
//    ^ punctuation.section.group.end.sv - meta.parenthesis.sv
    0 : begin : k
//    ^ punctuation.separator.colon.sv
//      ^^^^^ keyword.control.begin.sv
    end
  endcase
//^^^^^^^ keyword.control.endcase.sv
  assign x = 1;
//^^^^^^ keyword.control.assign.sv
endmodule
