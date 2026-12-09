// SYNTAX TEST "source-text.sv"

// An escaped keyword is a name wherever a name can stand, and never opens or
// closes the construct its keyword would.

  module \module (input logic \input , output logic \end );
//       ^^^^^^^ entity.name.type.sv
//                            ^^^^^^ variable.other.sv
//                                                  ^^^^ variable.other.sv
  typedef int \int ;
//            ^^^^ entity.name.type.sv
  \int \if ;
//^^^^ entity.name.type.sv
//     ^^^ variable.other.sv
  part \always (.\end (\if ), .\fork (\input ));
//     ^^^^^^^ variable.other.sv
//               ^^^^ variable.parameter.sv
//                     ^^^ variable.other.sv
  assign top.\end .q = \if ;
//           ^^^^ variable.other.sv
//                     ^^^ variable.other.sv
  always_comb begin
    if (\input ) \if = 1;
//      ^^^^^^ variable.other.sv
//               ^^^ variable.other.sv
    case (\if )
      \begin : \end = 0;
//    ^^^^^^ variable.other.sv
//             ^^^^ variable.other.sv
    endcase
//  ^^^^^^^ keyword.control.endcase.sv
  end
//^^^ keyword.control.end.sv
  function int \function (int \return );
//             ^^^^^^^^^ entity.name.function.sv
//                            ^^^^^^^ variable.other.sv
    return \return ;
//         ^^^^^^^ variable.other.sv
  endfunction
//^^^^^^^^^^^ storage.type.function.sv
  task \task ;
//     ^^^^^ entity.name.function.sv
    \end <= 1;
//  ^^^^ variable.other.sv
  endtask
//^^^^^^^ storage.type.task.sv
  generate
    if (1) begin : \endgenerate
//                 ^^^^^^^^^^^^ variable.other.block.sv
      logic q;
    end
  endgenerate
//^^^^^^^^^^^ keyword.control.endgenerate.sv
  int n = \function (\input );
//        ^^^^^^^^^ entity.name.function.sv
//                   ^^^^^^ variable.other.sv
  endmodule
//^^^^^^^^^ storage.type.module.sv

  module after;
//^^^^^^ storage.type.module.sv
//       ^^^^^ entity.name.type.sv
  endmodule
