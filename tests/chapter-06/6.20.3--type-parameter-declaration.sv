// SYNTAX TEST "source-text.sv"

// A type parameter reads the same in a parameter port list, after parameter
// and after localparam, since all three are type_parameter_declaration (A.2.1.1)

  class c #(type T = byte, int N = 2);
//        ^ punctuation.definition.parameter-port-list.sv
//         ^ punctuation.section.group.begin.sv
//          ^^^^ meta.type-parameter-declaration.sv storage.type.type.sv
//               ^ meta.type-parameter-declaration.sv entity.name.type.sv
//                   ^^^^ meta.type-parameter-declaration.sv meta.type-assignment.sv storage.type.built-in.sv
//                       ^ - meta.type-parameter-declaration.sv
//                         ^^^ storage.type.built-in.sv - meta.type-parameter-declaration.sv
//                             ^ variable.other.constant.sv - meta.type-parameter-declaration.sv
  endclass

  module m #(parameter type P = int, localparam type L = bit) ();
//         ^ punctuation.definition.parameter-port-list.sv
//           ^^^^^^^^^ meta.parameter-declaration.sv storage.modifier.parameter.sv
//                     ^^^^ meta.parameter-declaration.sv meta.type-parameter-declaration.sv storage.type.type.sv
//                          ^ meta.type-parameter-declaration.sv entity.name.type.sv
//                                 ^ - meta.parameter-declaration.sv
//                                   ^^^^^^^^^^ meta.local-parameter-declaration.sv storage.modifier.localparam.sv
//                                              ^^^^ meta.local-parameter-declaration.sv meta.type-parameter-declaration.sv storage.type.type.sv
//                                                   ^ meta.type-parameter-declaration.sv entity.name.type.sv
//                                                          ^ punctuation.section.group.end.sv - meta.type-parameter-declaration.sv
    localparam type E = logic;
//  ^^^^^^^^^^ storage.modifier.localparam.sv
//             ^^^^ meta.type-parameter-declaration.sv storage.type.type.sv
//                  ^ entity.name.type.sv
//                           ^ punctuation.terminator.semicolon.sv - meta.type-parameter-declaration.sv
    parameter type enum F = e_t;
//  ^^^^^^^^^ storage.modifier.parameter.sv
//            ^^^^ meta.type-parameter-declaration.sv storage.type.type.sv
//                 ^^^^ meta.type-parameter-declaration.sv storage.type.enum.sv
//                      ^ entity.name.type.sv
  endmodule

  interface class ic #(type T = int);
//                   ^ punctuation.definition.parameter-port-list.sv
//                     ^^^^ meta.type-parameter-declaration.sv storage.type.type.sv
//                          ^ entity.name.type.sv
  endclass
