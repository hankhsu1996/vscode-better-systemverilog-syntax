// SYNTAX TEST "source-text.sv"

// Clock and control checks on a block with a fast and a slow clock.

module clock_mon (input ck_fast, input ck_slow, input rst_n, input din);
  reg alarm;

  specify
    specparam rst_lo = 9, spike = 1;

    $nochange( posedge ck_slow, din, 1, 3 );
//  ^^^^^^^^^ keyword.other.nochange.sv
//             ^^^^^^^ keyword.other.posedge.sv
//                     ^^^^^^^ variable.other.sv
//                              ^^^ variable.other.sv
//                                   ^ constant.numeric.integer.sv
//                                      ^ constant.numeric.integer.sv
    $fullskew (negedge ck_fast &&& TEST, posedge ck_slow, 12, 28,,
//  ^^^^^^^^^ keyword.other.fullskew.sv
//             ^^^^^^^ keyword.other.negedge.sv
//                     ^^^^^^^ variable.other.sv
//                             ^^^ keyword.operator.timing-check-condition.sv
//                                 ^^^^ variable.other.constant.sv
//                                       ^^^^^^^ keyword.other.posedge.sv
//                                               ^^^^^^^ variable.other.sv
//                                                        ^^ constant.numeric.integer.sv
//                                                            ^^ constant.numeric.integer.sv
//                                                               ^ punctuation.separator.comma.sv
      by_event, keep_on);
//    ^^^^^^^^ variable.other.constant.sv
//              ^^^^^^^ variable.other.constant.sv

    $width (negedge rst_n, rst_lo);
//  ^^^^^^ keyword.other.width.sv
//          ^^^^^^^ keyword.other.negedge.sv
//                  ^^^^^ variable.other.sv
//                         ^^^^^^ variable.other.sv
    $width (posedge ck_fast, 7, 2, alarm);
//  ^^^^^^ keyword.other.width.sv
//          ^^^^^^^ keyword.other.posedge.sv
//                  ^^^^^^^ variable.other.sv
//                           ^ constant.numeric.integer.sv
//                              ^ constant.numeric.integer.sv
//                                 ^^^^^ variable.other.sv
    $width (negedge rst_n, rst_lo, 0, alarm);
//  ^^^^^^ keyword.other.width.sv
//          ^^^^^^^ keyword.other.negedge.sv
//                  ^^^^^ variable.other.sv
//                         ^^^^^^ variable.other.sv
//                                 ^ constant.numeric.integer.sv
//                                    ^^^^^ variable.other.sv
    $width (negedge rst_n, rst_lo, spike, alarm);
//  ^^^^^^ keyword.other.width.sv
//          ^^^^^^^ keyword.other.negedge.sv
//                  ^^^^^ variable.other.sv
//                         ^^^^^^ variable.other.sv
//                                 ^^^^^ variable.other.constant.sv
//                                        ^^^^^ variable.other.sv

    $timeskew (negedge ck_slow &&& BIST, posedge ck_fast, 19, ,
//  ^^^^^^^^^ keyword.other.timeskew.sv
//             ^^^^^^^ keyword.other.negedge.sv
//                     ^^^^^^^ variable.other.sv
//                             ^^^ keyword.operator.timing-check-condition.sv
//                                 ^^^^ variable.other.constant.sv
//                                       ^^^^^^^ keyword.other.posedge.sv
//                                               ^^^^^^^ variable.other.sv
//                                                        ^^ constant.numeric.integer.sv
//                                                            ^ punctuation.separator.comma.sv
      by_event,
//    ^^^^^^^^ variable.other.constant.sv
      keep_on);
//    ^^^^^^^ variable.other.constant.sv
  endspecify
endmodule
