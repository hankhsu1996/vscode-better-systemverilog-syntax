// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2026 WhiteePronx
// SPDX-License-Identifier: MIT
//
// IEEE Std 1800-2023, 23.2.2.3
// Rules for determining port kind, data type, and direction.


typedef logic [7:0] byte_t;
//<------ keyword.control.typedef.sv
//      ^^^^^ storage.type.built-in.sv
//            ^^^^^ meta.dimension.sv
//                  ^^^^^^ entity.name.type.sv
nettype logic [7:0] byte_net_t;
//<------ keyword.control.nettype.sv
//      ^^^^^ storage.type.built-in.sv
//            ^^^^^ meta.dimension.sv
//                  ^^^^^^^^^^ entity.name.type.sv



module input_ports (
  input a,
//^^^^^ storage.modifier.input.sv
//      ^ variable.other.sv
  input logic b,
//^^^^^ storage.modifier.input.sv
//      ^^^^^ storage.type.built-in.sv
//            ^ variable.other.sv
  input wire c,
//^^^^^ storage.modifier.input.sv
//      ^^^^ storage.type.built-in.sv
//           ^ variable.other.sv
  input wire logic d,
//^^^^^ storage.modifier.input.sv
//      ^^^^ storage.type.built-in.sv
//           ^^^^^ storage.type.built-in.sv
//                 ^ variable.other.sv
  input var e,
//^^^^^ storage.modifier.input.sv
//      ^^^ storage.modifier.var.sv
//          ^ variable.other.sv
  input var logic f,
//^^^^^ storage.modifier.input.sv
//      ^^^ storage.modifier.var.sv
//          ^^^^^ storage.type.built-in.sv
//                ^ variable.other.sv

  input [7:0] g,
//^^^^^ storage.modifier.input.sv
//      ^^^^^ meta.dimension.sv
//            ^ variable.other.sv
  input logic [7:0] h,
//^^^^^ storage.modifier.input.sv
//      ^^^^^ storage.type.built-in.sv
//            ^^^^^ meta.dimension.sv
//                  ^ variable.other.sv
  input wire signed [7:0] i,
//^^^^^ storage.modifier.input.sv
//      ^^^^ storage.type.built-in.sv
//           ^^^^^^ storage.modifier.signed.sv
//                  ^^^^^ meta.dimension.sv
//                        ^ variable.other.sv
  input wire logic signed [7:0] j,
//^^^^^ storage.modifier.input.sv
//      ^^^^ storage.type.built-in.sv
//           ^^^^^ storage.type.built-in.sv
//                 ^^^^^^ storage.modifier.signed.sv
//                        ^^^^^ meta.dimension.sv
//                              ^ variable.other.sv
  input var signed [7:0] k,
//^^^^^ storage.modifier.input.sv
//      ^^^ storage.modifier.var.sv
//          ^^^^^^ storage.modifier.signed.sv
//                 ^^^^^ meta.dimension.sv
//                       ^ variable.other.sv
  input var logic signed [7:0] l,
//^^^^^ storage.modifier.input.sv
//      ^^^ storage.modifier.var.sv
//          ^^^^^ storage.type.built-in.sv
//                ^^^^^^ storage.modifier.signed.sv
//                       ^^^^^ meta.dimension.sv
//                             ^ variable.other.sv

  input byte_t m,
//^^^^^ storage.modifier.input.sv
//      ^^^^^^ entity.name.type.sv
//             ^ variable.other.sv
  input wire byte_t n,
//^^^^^ storage.modifier.input.sv
//      ^^^^ storage.type.built-in.sv
//           ^^^^^^ entity.name.type.sv
//                  ^ variable.other.sv
  input var byte_t o,
//^^^^^ storage.modifier.input.sv
//      ^^^ storage.modifier.var.sv
//          ^^^^^^ entity.name.type.sv
//                 ^ variable.other.sv
  input byte_net_t p,
//^^^^^ storage.modifier.input.sv
//      ^^^^^^^^^^ entity.name.type.sv
//                 ^ variable.other.sv
  input interconnect q,
//^^^^^ storage.modifier.input.sv
//      ^^^^^^^^^^^^ storage.type.built-in.sv
//                   ^ variable.other.sv

  input wire logic r, s,
//^^^^^ storage.modifier.input.sv
//      ^^^^ storage.type.built-in.sv
//           ^^^^^ storage.type.built-in.sv
//                 ^ variable.other.sv
//                    ^ variable.other.sv
  input var logic t, u
//^^^^^ storage.modifier.input.sv
//      ^^^ storage.modifier.var.sv
//          ^^^^^ storage.type.built-in.sv
//                ^ variable.other.sv
//                   ^ variable.other.sv
);

endmodule



module output_ports (
  output a,
//^^^^^^ storage.modifier.output.sv
//       ^ variable.other.sv
  output logic b,
//^^^^^^ storage.modifier.output.sv
//       ^^^^^ storage.type.built-in.sv
//             ^ variable.other.sv
  output wire c,
//^^^^^^ storage.modifier.output.sv
//       ^^^^ storage.type.built-in.sv
//            ^ variable.other.sv
  output wire logic d,
//^^^^^^ storage.modifier.output.sv
//       ^^^^ storage.type.built-in.sv
//            ^^^^^ storage.type.built-in.sv
//                  ^ variable.other.sv
  output var e,
//^^^^^^ storage.modifier.output.sv
//       ^^^ storage.modifier.var.sv
//           ^ variable.other.sv
  output var logic f,
//^^^^^^ storage.modifier.output.sv
//       ^^^ storage.modifier.var.sv
//           ^^^^^ storage.type.built-in.sv
//                 ^ variable.other.sv

  output [7:0] g,
//^^^^^^ storage.modifier.output.sv
//       ^^^^^ meta.dimension.sv
//             ^ variable.other.sv
  output logic [7:0] h,
//^^^^^^ storage.modifier.output.sv
//       ^^^^^ storage.type.built-in.sv
//             ^^^^^ meta.dimension.sv
//                   ^ variable.other.sv
  output wire unsigned [7:0] i,
//^^^^^^ storage.modifier.output.sv
//       ^^^^ storage.type.built-in.sv
//            ^^^^^^^^ storage.modifier.unsigned.sv
//                     ^^^^^ meta.dimension.sv
//                           ^ variable.other.sv
  output wire logic unsigned [7:0] j,
//^^^^^^ storage.modifier.output.sv
//       ^^^^ storage.type.built-in.sv
//            ^^^^^ storage.type.built-in.sv
//                  ^^^^^^^^ storage.modifier.unsigned.sv
//                           ^^^^^ meta.dimension.sv
//                                 ^ variable.other.sv
  output var unsigned [7:0] k,
//^^^^^^ storage.modifier.output.sv
//       ^^^ storage.modifier.var.sv
//           ^^^^^^^^ storage.modifier.unsigned.sv
//                    ^^^^^ meta.dimension.sv
//                          ^ variable.other.sv
  output var logic unsigned [7:0] l,
//^^^^^^ storage.modifier.output.sv
//       ^^^ storage.modifier.var.sv
//           ^^^^^ storage.type.built-in.sv
//                 ^^^^^^^^ storage.modifier.unsigned.sv
//                          ^^^^^ meta.dimension.sv
//                                ^ variable.other.sv

  output byte_t m,
//^^^^^^ storage.modifier.output.sv
//       ^^^^^^ entity.name.type.sv
//              ^ variable.other.sv
  output wire byte_t n,
//^^^^^^ storage.modifier.output.sv
//       ^^^^ storage.type.built-in.sv
//            ^^^^^^ entity.name.type.sv
//                   ^ variable.other.sv
  output var byte_t o,
//^^^^^^ storage.modifier.output.sv
//       ^^^ storage.modifier.var.sv
//           ^^^^^^ entity.name.type.sv
//                  ^ variable.other.sv
  output byte_net_t p,
//^^^^^^ storage.modifier.output.sv
//       ^^^^^^^^^^ entity.name.type.sv
//                  ^ variable.other.sv
  output interconnect q,
//^^^^^^ storage.modifier.output.sv
//       ^^^^^^^^^^^^ storage.type.built-in.sv
//                    ^ variable.other.sv

  output wire logic r, s,
//^^^^^^ storage.modifier.output.sv
//       ^^^^ storage.type.built-in.sv
//            ^^^^^ storage.type.built-in.sv
//                  ^ variable.other.sv
//                     ^ variable.other.sv
  output var logic t, u
//^^^^^^ storage.modifier.output.sv
//       ^^^ storage.modifier.var.sv
//           ^^^^^ storage.type.built-in.sv
//                 ^ variable.other.sv
//                    ^ variable.other.sv
);

endmodule



module inout_ports (
  inout a,
//^^^^^ storage.modifier.inout.sv
//      ^ variable.other.sv
  inout logic b,
//^^^^^ storage.modifier.inout.sv
//      ^^^^^ storage.type.built-in.sv
//            ^ variable.other.sv
  inout wire c,
//^^^^^ storage.modifier.inout.sv
//      ^^^^ storage.type.built-in.sv
//           ^ variable.other.sv
  inout wire logic d,
//^^^^^ storage.modifier.inout.sv
//      ^^^^ storage.type.built-in.sv
//           ^^^^^ storage.type.built-in.sv
//                 ^ variable.other.sv

  inout [7:0] e,
//^^^^^ storage.modifier.inout.sv
//      ^^^^^ meta.dimension.sv
//            ^ variable.other.sv
  inout logic signed [7:0] f,
//^^^^^ storage.modifier.inout.sv
//      ^^^^^ storage.type.built-in.sv
//            ^^^^^^ storage.modifier.signed.sv
//                   ^^^^^ meta.dimension.sv
//                         ^ variable.other.sv
  inout wire unsigned [7:0] g,
//^^^^^ storage.modifier.inout.sv
//      ^^^^ storage.type.built-in.sv
//           ^^^^^^^^ storage.modifier.unsigned.sv
//                    ^^^^^ meta.dimension.sv
//                          ^ variable.other.sv
  inout wire logic signed [7:0] h,
//^^^^^ storage.modifier.inout.sv
//      ^^^^ storage.type.built-in.sv
//           ^^^^^ storage.type.built-in.sv
//                 ^^^^^^ storage.modifier.signed.sv
//                        ^^^^^ meta.dimension.sv
//                              ^ variable.other.sv

  inout byte_t i,
//^^^^^ storage.modifier.inout.sv
//      ^^^^^^ entity.name.type.sv
//             ^ variable.other.sv
  inout wire byte_t j,
//^^^^^ storage.modifier.inout.sv
//      ^^^^ storage.type.built-in.sv
//           ^^^^^^ entity.name.type.sv
//                  ^ variable.other.sv
  inout byte_net_t k,
//^^^^^ storage.modifier.inout.sv
//      ^^^^^^^^^^ entity.name.type.sv
//                 ^ variable.other.sv
  inout interconnect l,
//^^^^^ storage.modifier.inout.sv
//      ^^^^^^^^^^^^ storage.type.built-in.sv
//                   ^ variable.other.sv

  inout wire logic m, n
//^^^^^ storage.modifier.inout.sv
//      ^^^^ storage.type.built-in.sv
//           ^^^^^ storage.type.built-in.sv
//                 ^ variable.other.sv
//                    ^ variable.other.sv
);

endmodule



module ref_ports (
  ref a,
//^^^ storage.modifier.ref.sv
//    ^ variable.other.sv
  ref logic b,
//^^^ storage.modifier.ref.sv
//    ^^^^^ storage.type.built-in.sv
//          ^ variable.other.sv
  ref var c,
//^^^ storage.modifier.ref.sv
//    ^^^ storage.modifier.var.sv
//        ^ variable.other.sv
  ref var logic d,
//^^^ storage.modifier.ref.sv
//    ^^^ storage.modifier.var.sv
//        ^^^^^ storage.type.built-in.sv
//              ^ variable.other.sv

  ref [7:0] e,
//^^^ storage.modifier.ref.sv
//    ^^^^^ meta.dimension.sv
//          ^ variable.other.sv
  ref logic signed [7:0] f,
//^^^ storage.modifier.ref.sv
//    ^^^^^ storage.type.built-in.sv
//          ^^^^^^ storage.modifier.signed.sv
//                 ^^^^^ meta.dimension.sv
//                       ^ variable.other.sv
  ref var unsigned [7:0] g,
//^^^ storage.modifier.ref.sv
//    ^^^ storage.modifier.var.sv
//        ^^^^^^^^ storage.modifier.unsigned.sv
//                 ^^^^^ meta.dimension.sv
//                       ^ variable.other.sv
  ref var logic signed [7:0] h,
//^^^ storage.modifier.ref.sv
//    ^^^ storage.modifier.var.sv
//        ^^^^^ storage.type.built-in.sv
//              ^^^^^^ storage.modifier.signed.sv
//                     ^^^^^ meta.dimension.sv
//                           ^ variable.other.sv

  ref byte_t i,
//^^^ storage.modifier.ref.sv
//    ^^^^^^ entity.name.type.sv
//           ^ variable.other.sv
  ref var byte_t j,
//^^^ storage.modifier.ref.sv
//    ^^^ storage.modifier.var.sv
//        ^^^^^^ entity.name.type.sv
//               ^ variable.other.sv

  ref logic k, l,
//^^^ storage.modifier.ref.sv
//    ^^^^^ storage.type.built-in.sv
//          ^ variable.other.sv
//             ^ variable.other.sv
  ref var logic m, n
//^^^ storage.modifier.ref.sv
//    ^^^ storage.modifier.var.sv
//        ^^^^^ storage.type.built-in.sv
//              ^ variable.other.sv
//                 ^ variable.other.sv
);

endmodule



module net_type_ports (
  input wire a,
//^^^^^ storage.modifier.input.sv
//      ^^^^ storage.type.built-in.sv
//           ^ variable.other.sv
  input uwire b,
//^^^^^ storage.modifier.input.sv
//      ^^^^^ storage.type.built-in.sv
//            ^ variable.other.sv
  input tri c,
//^^^^^ storage.modifier.input.sv
//      ^^^ storage.type.built-in.sv
//          ^ variable.other.sv
  input tri0 d,
//^^^^^ storage.modifier.input.sv
//      ^^^^ storage.type.built-in.sv
//           ^ variable.other.sv
  input tri1 e,
//^^^^^ storage.modifier.input.sv
//      ^^^^ storage.type.built-in.sv
//           ^ variable.other.sv
  input triand f,
//^^^^^ storage.modifier.input.sv
//      ^^^^^^ storage.type.built-in.sv
//             ^ variable.other.sv
  input trior g,
//^^^^^ storage.modifier.input.sv
//      ^^^^^ storage.type.built-in.sv
//            ^ variable.other.sv
  input trireg h,
//^^^^^ storage.modifier.input.sv
//      ^^^^^^ storage.type.built-in.sv
//             ^ variable.other.sv
  input wand i,
//^^^^^ storage.modifier.input.sv
//      ^^^^ storage.type.built-in.sv
//           ^ variable.other.sv
  input wor j,
//^^^^^ storage.modifier.input.sv
//      ^^^ storage.type.built-in.sv
//          ^ variable.other.sv
  input supply0 k,
//^^^^^ storage.modifier.input.sv
//      ^^^^^^^ storage.type.built-in.sv
//              ^ variable.other.sv
  input supply1 l
//^^^^^ storage.modifier.input.sv
//      ^^^^^^^ storage.type.built-in.sv
//              ^ variable.other.sv
);

endmodule



module identifier_boundary_ports (
  input var logic variable,
//^^^^^ storage.modifier.input.sv
//      ^^^ storage.modifier.var.sv
//          ^^^^^ storage.type.built-in.sv
//                ^^^^^^^^ variable.other.sv
  input var logic var_,
//^^^^^ storage.modifier.input.sv
//      ^^^ storage.modifier.var.sv
//          ^^^^^ storage.type.built-in.sv
//                ^^^^ variable.other.sv
  input var logic var$,
//^^^^^ storage.modifier.input.sv
//      ^^^ storage.modifier.var.sv
//          ^^^^^ storage.type.built-in.sv
//                ^^^^ variable.other.sv
  input var logic var1,
//^^^^^ storage.modifier.input.sv
//      ^^^ storage.modifier.var.sv
//          ^^^^^ storage.type.built-in.sv
//                ^^^^ variable.other.sv
  input var logic myvar,
//^^^^^ storage.modifier.input.sv
//      ^^^ storage.modifier.var.sv
//          ^^^^^ storage.type.built-in.sv
//                ^^^^^ variable.other.sv
  input var logic \var ,
//^^^^^ storage.modifier.input.sv
//      ^^^ storage.modifier.var.sv
//          ^^^^^ storage.type.built-in.sv
//                ^^^^ variable.other.sv
  input var logic \wire ,
//^^^^^ storage.modifier.input.sv
//      ^^^ storage.modifier.var.sv
//          ^^^^^ storage.type.built-in.sv
//                ^^^^^ variable.other.sv
  input var logic \signed ,
//^^^^^ storage.modifier.input.sv
//      ^^^ storage.modifier.var.sv
//          ^^^^^ storage.type.built-in.sv
//                ^^^^^^^ variable.other.sv
  input var logic \unsigned
//^^^^^ storage.modifier.input.sv
//      ^^^ storage.modifier.var.sv
//          ^^^^^ storage.type.built-in.sv
//                ^^^^^^^^^ variable.other.sv
);

endmodule



module whitespace_ports (
  input /* comment */ var logic a,
//^^^^^ storage.modifier.input.sv
//                    ^^^ storage.modifier.var.sv
//                        ^^^^^ storage.type.built-in.sv
//                              ^ variable.other.sv
  input var /* comment */ logic b,
//^^^^^ storage.modifier.input.sv
//      ^^^ storage.modifier.var.sv
//                        ^^^^^ storage.type.built-in.sv
//                              ^ variable.other.sv
  input var logic /* comment */ c,
//^^^^^ storage.modifier.input.sv
//      ^^^ storage.modifier.var.sv
//          ^^^^^ storage.type.built-in.sv
//                              ^ variable.other.sv

  input
//^^^^^ storage.modifier.input.sv
    var logic d,
//  ^^^ storage.modifier.var.sv
//      ^^^^^ storage.type.built-in.sv
//            ^ variable.other.sv
  input var
//^^^^^ storage.modifier.input.sv
//      ^^^ storage.modifier.var.sv
    logic e,
//  ^^^^^ storage.type.built-in.sv
//        ^ variable.other.sv
  input var logic
//^^^^^ storage.modifier.input.sv
//      ^^^ storage.modifier.var.sv
//          ^^^^^ storage.type.built-in.sv
    f,
//  ^ variable.other.sv

  output /* comment */ var logic g,
//^^^^^^ storage.modifier.output.sv
//                     ^^^ storage.modifier.var.sv
//                         ^^^^^ storage.type.built-in.sv
//                               ^ variable.other.sv
  output var /* comment */ logic h,
//^^^^^^ storage.modifier.output.sv
//       ^^^ storage.modifier.var.sv
//                         ^^^^^ storage.type.built-in.sv
//                               ^ variable.other.sv
  output var logic /* comment */ i,
//^^^^^^ storage.modifier.output.sv
//       ^^^ storage.modifier.var.sv
//           ^^^^^ storage.type.built-in.sv
//                               ^ variable.other.sv

  output
//^^^^^^ storage.modifier.output.sv
    var logic j,
//  ^^^ storage.modifier.var.sv
//      ^^^^^ storage.type.built-in.sv
//            ^ variable.other.sv
  output var
//^^^^^^ storage.modifier.output.sv
//       ^^^ storage.modifier.var.sv
    logic k,
//  ^^^^^ storage.type.built-in.sv
//        ^ variable.other.sv
  output var logic
//^^^^^^ storage.modifier.output.sv
//       ^^^ storage.modifier.var.sv
//           ^^^^^ storage.type.built-in.sv
    l
//  ^ variable.other.sv
);

endmodule



module body_declarations;

  var a;
//^^^ storage.modifier.var.sv
//    ^ variable.other.sv
  var logic b;
//^^^ storage.modifier.var.sv
//    ^^^^^ storage.type.built-in.sv
//          ^ variable.other.sv
  var logic signed [7:0] c;
//^^^ storage.modifier.var.sv
//    ^^^^^ storage.type.built-in.sv
//          ^^^^^^ storage.modifier.signed.sv
//                 ^^^^^ meta.dimension.sv
//                       ^ variable.other.sv

  wire d;
//^^^^ storage.type.built-in.sv
//     ^ variable.other.sv
  wire logic e;
//^^^^ storage.type.built-in.sv
//     ^^^^^ storage.type.built-in.sv
//           ^ variable.other.sv
  wire logic unsigned [7:0] f;
//^^^^ storage.type.built-in.sv
//     ^^^^^ storage.type.built-in.sv
//           ^^^^^^^^ storage.modifier.unsigned.sv
//                    ^^^^^ meta.dimension.sv
//                          ^ variable.other.sv

endmodule
