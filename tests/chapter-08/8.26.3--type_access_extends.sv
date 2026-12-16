// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module class_tb ();
  interface class ihello;
    typedef int int_t;
//  ^^^^^^^ keyword.control.typedef.sv
//          ^^^ storage.type.built-in.sv
//              ^^^^^ entity.name.type.sv
    pure virtual function void hello(int_t val);
  endclass

  interface class ihello_ex extends ihello;
//^^^^^^^^^ storage.type.interface.sv
//          ^^^^^ storage.type.class.sv
//                ^^^^^^^^^ entity.name.type.sv
//                          ^^^^^^^ storage.modifier.extends.sv
//                                  ^^^^^^ entity.name.type.sv
    pure virtual function void hello_ex(int_t v1, int_t v2);
//  ^^^^ storage.modifier.pure.sv
//       ^^^^^^^ storage.modifier.virtual.sv
//               ^^^^^^^^ storage.type.function.sv
//                        ^^^^ storage.type.built-in.sv
//                             ^^^^^^^^ entity.name.function.sv
//                                     ^ punctuation.section.group.begin.sv
//                                      ^^^^^ entity.name.type.sv
//                                            ^^ variable.other.sv
//                                              ^ punctuation.separator.comma.sv
//                                                ^^^^^ entity.name.type.sv
//                                                      ^^ variable.other.sv
//                                                        ^ punctuation.section.group.end.sv
  endclass
endmodule
