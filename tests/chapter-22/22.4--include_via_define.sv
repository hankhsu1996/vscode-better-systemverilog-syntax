// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

`define DO_INCLUDE(FN) `include FN
//<------- keyword.control.define.sv
//      ^^^^^^^^^^ entity.name.function.preprocessor.sv
//                 ^^ variable.other.sv
//                     ^^^^^^^^ keyword.control.include.sv
//                              ^^ variable.other.sv

// Check that multiple define references don't throw a multiple `include-on-line error
`DO_INCLUDE("dummy_include.sv") `DO_INCLUDE("dummy_include.sv")
//<----------- entity.name.function.preprocessor.sv
//          ^^^^^^^^^^^^^^^^^^ string.quoted.double.sv
//                              ^^^^^^^^^^^ entity.name.function.preprocessor.sv
//                                          ^^^^^^^^^^^^^^^^^^ string.quoted.double.sv

// Check that ifdefs
`ifdef NEVER
//<------ keyword.control.ifdef.sv
//     ^^^^^ entity.name.function.preprocessor.sv
  `DO_INCLUDE("SHOULD_NOT_BE_INCLUDED")
//^^^^^^^^^^^ entity.name.function.preprocessor.sv
//            ^^^^^^^^^^^^^^^^^^^^^^^^ string.quoted.double.sv
`endif
//<------ keyword.control.endif.sv

module top ();
endmodule
