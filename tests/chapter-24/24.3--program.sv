// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

  program prog(input wire a, input wire b);
//^^^^^^^ storage.type.program.sv
//        ^^^^ entity.name.type.sv
//            ^ punctuation.section.group.begin.sv
//             ^^^^^ storage.modifier.input.sv
//                   ^^^^ storage.type.built-in.sv
//                        ^ variable.other.sv
//                         ^ punctuation.separator.comma.sv
//                           ^^^^^ storage.modifier.input.sv
//                                 ^^^^ storage.type.built-in.sv
//                                      ^ variable.other.sv
//                                       ^ punctuation.section.group.end.sv
//                                        ^ punctuation.terminator.semicolon.sv
    initial $display(":assert: (%d == %d)", a, b);
//  ^^^^^^^ keyword.control.initial.sv
//          ^^^^^^^^ entity.name.function.sv
  endprogram
//^^^^^^^^^^ storage.type.program.sv

module top();

  wire a = 1;
  wire b = 1;

  prog p(a, b);
//^^^^ entity.name.type.sv
//     ^ variable.other.sv
//      ^ punctuation.section.group.begin.sv
//       ^ variable.other.sv
//        ^ punctuation.separator.comma.sv
//          ^ variable.other.sv
//           ^ punctuation.section.group.end.sv
//            ^ punctuation.terminator.semicolon.sv

endmodule
