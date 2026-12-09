// SYNTAX TEST "source-text.sv"
//
// Copyright (c) 2026 WhiteePronx
// SPDX-License-Identifier: MIT

/*
:name: timeunits-declaration
:description: Time unit and time precision declarations
:tags: 23.2.1
*/

module top;

  timeunit 1ns;
//^^^^^^^^ storage.type.timeunit.sv
//         ^ constant.numeric.integer.sv
//          ^^ constant.numeric.time-unit.sv
//            ^ punctuation.terminator.semicolon.sv

  timeunit 1ns/1ps;
//^^^^^^^^ storage.type.timeunit.sv
//         ^ constant.numeric.integer.sv
//          ^^ constant.numeric.time-unit.sv
//            ^ punctuation.separator.slash.sv
//             ^ constant.numeric.integer.sv
//              ^^ constant.numeric.time-unit.sv
//                ^ punctuation.terminator.semicolon.sv

  timeunit 1ns / 1ps;
//^^^^^^^^ storage.type.timeunit.sv
//         ^ constant.numeric.integer.sv
//          ^^ constant.numeric.time-unit.sv
//             ^ punctuation.separator.slash.sv
//               ^ constant.numeric.integer.sv
//                ^^ constant.numeric.time-unit.sv
//                  ^ punctuation.terminator.semicolon.sv

  timeunit 1ns /* */ / 1ps;
//^^^^^^^^ storage.type.timeunit.sv
//         ^ constant.numeric.integer.sv
//          ^^ constant.numeric.time-unit.sv
//             ^^^^^ comment.block.sv
//                   ^ punctuation.separator.slash.sv
//                     ^ constant.numeric.integer.sv
//                      ^^ constant.numeric.time-unit.sv
//                        ^ punctuation.terminator.semicolon.sv

  timeunit 1ns
//^^^^^^^^ storage.type.timeunit.sv
//         ^ constant.numeric.integer.sv
//          ^^ constant.numeric.time-unit.sv
  / 1ps;
//^ punctuation.separator.slash.sv
//  ^ constant.numeric.integer.sv
//   ^^ constant.numeric.time-unit.sv
//     ^ punctuation.terminator.semicolon.sv

  timeprecision 1ps;
//^^^^^^^^^^^^^ storage.type.timeprecision.sv
//              ^ constant.numeric.integer.sv
//               ^^ constant.numeric.time-unit.sv
//                 ^ punctuation.terminator.semicolon.sv

endmodule
