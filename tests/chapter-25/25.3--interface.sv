// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

  interface test_bus;
//^^^^^^^^^ storage.type.interface.sv
//          ^^^^^^^^ entity.name.type.sv
//                  ^ punctuation.terminator.semicolon.sv
    logic test_pad;
//  ^^^^^ storage.type.built-in.sv
//        ^^^^^^^^ variable.other.sv
//                ^ punctuation.terminator.semicolon.sv
  endinterface: test_bus
//^^^^^^^^^^^^ storage.type.interface.sv
//            ^ punctuation.separator.colon.sv
//              ^^^^^^^^ entity.name.type.sv


module sub(test_bus iface);
//         ^^^^^^^^ entity.name.type.sv
//                  ^^^^^ variable.other.sv
endmodule

module top;
  test_bus iface();
//^^^^^^^^ entity.name.type.sv
//         ^^^^^ variable.other.sv
//              ^ punctuation.section.group.begin.sv
//               ^ punctuation.section.group.end.sv
  sub sub (.iface);
//^^^ entity.name.type.sv
//    ^^^ variable.other.sv
//        ^ punctuation.section.group.begin.sv
//         ^ punctuation.definition.named-port-connection.sv
//          ^^^^^ variable.parameter.sv
//               ^ punctuation.section.group.end.sv
//                ^ punctuation.terminator.semicolon.sv
endmodule
