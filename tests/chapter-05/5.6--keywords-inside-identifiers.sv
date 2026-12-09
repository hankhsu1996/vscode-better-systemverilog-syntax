// SYNTAX TEST "source-text.sv"

// "$" is part of an identifier, so a keyword joined to it by "$" is only part
// of a longer name. Each block below must still end at its own end keyword.

module ports (input logic go$if, output logic stop$end);
//                        ^^^^^ variable.other.sv
//                                            ^^^^^^^^ variable.other.sv
  logic begin$, case$x, a$module, end$;
//      ^^^^^^ variable.other.sv
//              ^^^^^^ variable.other.sv
//                      ^^^^^^^^ variable.other.sv
//                                ^^^^ variable.other.sv
  assign stop$end = go$if & begin$;
//       ^^^^^^^^ variable.other.sv
//                  ^^^^^ variable.other.sv
//                          ^^^^^^ variable.other.sv
  always_comb begin : run$
    if (go$if) end$ = 1;
//      ^^^^^ variable.other.sv
//             ^^^^ variable.other.sv
    case (case$x)
//        ^^^^^^ variable.other.sv
      a$module: end$ = 0;
//    ^^^^^^^^ variable.other.sv
//              ^^^^ variable.other.sv
    endcase
//  ^^^^^^^ keyword.control.endcase.sv
    $display(go$if);
//           ^^^^^ variable.other.sv
  end : run$
//^^^ keyword.control.end.sv
//      ^^^^ variable.other.block.sv
endmodule
// <--------- storage.type.module.sv

module after;
// <------ storage.type.module.sv
//     ^^^^^ entity.name.type.sv
endmodule
