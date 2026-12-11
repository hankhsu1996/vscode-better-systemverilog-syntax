// SYNTAX TEST "source-text.sv"

// A timing check whose parenthesis starts on a later line keeps its
// parenthesis, and ends before its semicolon
module timing_check_paren_on_next_line;
  specify
    $setup
//  ^^^^^^ keyword.other.setup.sv
      (d, posedge clk, 1);
//    ^ meta.setup-timing-check.sv punctuation.section.group.begin.sv
//                      ^ meta.setup-timing-check.sv punctuation.section.group.end.sv
//                       ^ punctuation.terminator.semicolon.sv - meta.setup-timing-check.sv
    $hold
//  ^^^^^ keyword.other.hold.sv
      (posedge clk, d, 1);
//    ^ meta.hold-timing-check.sv punctuation.section.group.begin.sv
//                      ^ meta.hold-timing-check.sv punctuation.section.group.end.sv
//                       ^ punctuation.terminator.semicolon.sv - meta.hold-timing-check.sv
    $setuphold
//  ^^^^^^^^^^ keyword.other.setuphold.sv
      (posedge clk, d, 1, 1);
//    ^ meta.setuphold-timing-check.sv punctuation.section.group.begin.sv
//                         ^ meta.setuphold-timing-check.sv punctuation.section.group.end.sv
//                          ^ punctuation.terminator.semicolon.sv - meta.setuphold-timing-check.sv
    $recovery
//  ^^^^^^^^^ keyword.other.recovery.sv
      (posedge clk, d, 1);
//    ^ meta.recovery-timing-check.sv punctuation.section.group.begin.sv
//                      ^ meta.recovery-timing-check.sv punctuation.section.group.end.sv
//                       ^ punctuation.terminator.semicolon.sv - meta.recovery-timing-check.sv
    $removal
//  ^^^^^^^^ keyword.other.removal.sv
      (posedge clk, d, 1);
//    ^ meta.removal-timing-check.sv punctuation.section.group.begin.sv
//                      ^ meta.removal-timing-check.sv punctuation.section.group.end.sv
//                       ^ punctuation.terminator.semicolon.sv - meta.removal-timing-check.sv
    $recrem
//  ^^^^^^^ keyword.other.recrem.sv
      (posedge clk, d, 1, 1);
//    ^ meta.recrem-timing-check.sv punctuation.section.group.begin.sv
//                         ^ meta.recrem-timing-check.sv punctuation.section.group.end.sv
//                          ^ punctuation.terminator.semicolon.sv - meta.recrem-timing-check.sv
    $skew
//  ^^^^^ keyword.other.skew.sv
      (posedge clk, d, 1);
//    ^ meta.skew-timing-check.sv punctuation.section.group.begin.sv
//                      ^ meta.skew-timing-check.sv punctuation.section.group.end.sv
//                       ^ punctuation.terminator.semicolon.sv - meta.skew-timing-check.sv
    $timeskew
//  ^^^^^^^^^ keyword.other.timeskew.sv
      (posedge clk, d, 1);
//    ^ meta.timeskew-timing-check.sv punctuation.section.group.begin.sv
//                      ^ meta.timeskew-timing-check.sv punctuation.section.group.end.sv
//                       ^ punctuation.terminator.semicolon.sv - meta.timeskew-timing-check.sv
    $fullskew
//  ^^^^^^^^^ keyword.other.fullskew.sv
      (posedge clk, d, 1, 1);
//    ^ meta.fullskew-timing-check.sv punctuation.section.group.begin.sv
//                         ^ meta.fullskew-timing-check.sv punctuation.section.group.end.sv
//                          ^ punctuation.terminator.semicolon.sv - meta.fullskew-timing-check.sv
    $period
//  ^^^^^^^ keyword.other.period.sv
      (posedge clk, 1);
//    ^ meta.period-timing-check.sv punctuation.section.group.begin.sv
//                   ^ meta.period-timing-check.sv punctuation.section.group.end.sv
//                    ^ punctuation.terminator.semicolon.sv - meta.period-timing-check.sv
    $width
//  ^^^^^^ keyword.other.width.sv
      (posedge clk, 1);
//    ^ meta.width-timing-check.sv punctuation.section.group.begin.sv
//                   ^ meta.width-timing-check.sv punctuation.section.group.end.sv
//                    ^ punctuation.terminator.semicolon.sv - meta.width-timing-check.sv
    $nochange
//  ^^^^^^^^^ keyword.other.nochange.sv
      (posedge clk, d, 1, 1);
//    ^ meta.nochange-timing-check.sv punctuation.section.group.begin.sv
//                         ^ meta.nochange-timing-check.sv punctuation.section.group.end.sv
//                          ^ punctuation.terminator.semicolon.sv - meta.nochange-timing-check.sv
    specparam t = 1;
//  ^^^^^^^^^ storage.modifier.specparam.sv - meta.nochange-timing-check.sv
  endspecify
endmodule
