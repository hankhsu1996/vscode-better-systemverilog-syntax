// SYNTAX TEST "source-text.sv"
module escaped_keywords (
  input logic \module ,
//            ^^^^^^^ variable.other.sv
  output logic \endmodule
//             ^^^^^^^^^^ variable.other.sv
);
  logic \end ;
//      ^^^^ variable.other.sv
  assign \end = \module ;
//       ^^^^ variable.other.sv
//              ^^^^^^^ variable.other.sv
  assign \endmodule = \end ;
//       ^^^^^^^^^^ variable.other.sv
//                    ^^^^ variable.other.sv
endmodule
// <- storage.type.module.sv
