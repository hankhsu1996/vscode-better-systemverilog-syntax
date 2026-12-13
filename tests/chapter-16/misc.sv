// SYNTAX TEST "source-text.sv"

// Properties of a DRAM controller, one or more for each form of 16.12 and the
// multiclock forms of 16.13. The assertion statements that use them are last.

let row_closed = $fell(act_q) && open_cnt != 3'd0 && !$fell(ref_q);
//  ^^^^^^^^^^ entity.name.function.sv
//                     ^^^^^ variable.other.sv
//                               ^^^^^^^^ variable.other.sv
//                                                          ^^^^^ variable.other.sv
let can_refresh = row_closed && !ref_busy;
//  ^^^^^^^^^^^ entity.name.function.sv
//                ^^^^^^^^^^ variable.other.sv
//                               ^^^^^^^^ variable.other.sv

property act_then_rd;
//       ^^^^^^^^^^^ entity.name.type.sv
  act_q ##3 rd_q;
//^^^^^ variable.other.sv
//          ^^^^ variable.other.sv
endproperty

property close_in_time;
//       ^^^^^^^^^^^^^ entity.name.type.sv
  @(posedge mclk)
//          ^^^^ variable.other.sv
  pre_cmd ##1 $rose(pre_q) |=> ##[0:3] row_closed;
//^^^^^^^ variable.other.sv
//                  ^^^^^ variable.other.sv
//                                     ^^^^^^^^^^ variable.other.sv
endproperty

property refresh_follows;
//       ^^^^^^^^^^^^^^^ entity.name.type.sv
  @(negedge mclk) can_refresh |=> $rose(ref_q) ##4 $fell(ref_q);
//                ^^^^^^^^^^^ variable.other.sv
//                                      ^^^^^ variable.other.sv
//                                                       ^^^^^ variable.other.sv
endproperty

property burst_same_row;
//       ^^^^^^^^^^^^^^ entity.name.type.sv
  (rd_req | wr_req) && (row_q[12:3] == row_d) ##0 rd_req [*4] |->
// ^^^^^^ variable.other.sv
//          ^^^^^^ variable.other.sv
//                      ^^^^^ variable.other.sv
//                                     ^^^^^ variable.other.sv
//                                                ^^^^^^ variable.other.sv
  ##[1:3] !wr_req &&(col_q[2:0]==col_d) ##0 bank_q == bank_d;
//         ^^^^^^ variable.other.sv
//                   ^^^^^ variable.other.sv
//                               ^^^^^ variable.other.sv
//                                          ^^^^^^ variable.other.sv
//                                                    ^^^^^^ variable.other.sv
endproperty

property burst_same_row_nested;
  (rd_req | wr_req) |-> (row_q[12:3] == row_d) [*4] |->
// ^^^^^^ variable.other.sv
//                       ^^^^^ variable.other.sv
  ##[1:3] !wr_req && (col_q[2:0] == col_d);
//         ^^^^^^ variable.other.sv
//                    ^^^^^ variable.other.sv
endproperty

property init_settles;
  (init_done ##2 cal_ok #-# always !cal_err) or
//               ^^^^^^ variable.other.sv
//                          ^^^^^^ keyword.other.always.sv
//                                  ^^^^^^^ variable.other.sv
  (init_done [*2] #=# always cal_ok);
// ^^^^^^^^^ variable.other.sv
//                    ^^^^^^ keyword.other.always.sv
//                           ^^^^^^ variable.other.sv
endproperty

property refresh_soon;
  (nexttime ref_q) and (s_nexttime ref_q) and
// ^^^^^^^^ keyword.other.nexttime.sv
//                      ^^^^^^^^^^ keyword.other.s_nexttime.sv
  (nexttime [4] ref_q) and (s_nexttime[6] ref_q);
// ^^^^^^^^ keyword.other.nexttime.sv
//           ^ constant.numeric.integer.sv
//                          ^^^^^^^^^^ keyword.other.s_nexttime.sv
//                                     ^ constant.numeric.integer.sv
endproperty

property refresh_forever;
  (s_nexttime s_eventually ref_q) or (nexttime always ref_ok) or
// ^^^^^^^^^^ keyword.other.s_nexttime.sv
//            ^^^^^^^^^^^^ keyword.other.s_eventually.sv
//                                    ^^^^^^^^ keyword.other.nexttime.sv
//                                             ^^^^^^ keyword.other.always.sv
  (nexttime s_eventually ref_q) or (s_nexttime always ref_ok);
// ^^^^^^^^ keyword.other.nexttime.sv
//          ^^^^^^^^^^^^ keyword.other.s_eventually.sv
//                                  ^^^^^^^^^^ keyword.other.s_nexttime.sv
//                                             ^^^^^^ keyword.other.always.sv
endproperty

property powered_up;
  pwr_ok ##2 clk_ok |=> always !brownout;
//^^^^^^ variable.other.sv
//           ^^^^^^ variable.other.sv
//                      ^^^^^^ keyword.other.always.sv
endproperty

property stays_calibrated;
  (s_always [2:9] cal_ok) and (always [3:$] cal_ok) and (always [2:9] !cal_err);
// ^^^^^^^^ keyword.other.s_always.sv
//                             ^^^^^^ keyword.other.always.sv
//                                       ^ constant.numeric.dollar.sv
//                                                       ^^^^^^ keyword.other.always.sv
endproperty

property stays_calibrated_bad;
  s_always [4:$] cal_ok; // Illegal, s_always needs a bounded range
//^^^^^^^^ keyword.other.s_always.sv
endproperty

property hold_until_ack;
  (cmd_v s_until_with cmd_ack) and (cmd_v until cmd_ack) and
// ^^^^^ variable.other.sv
//       ^^^^^^^^^^^^ keyword.other.s_until_with.sv
//                    ^^^^^^^ variable.other.sv
//                                  ^^^^^ variable.other.sv
//                                        ^^^^^ keyword.other.until.sv
//                                              ^^^^^^^ variable.other.sv
  (cmd_v until_with cmd_ack) and (cmd_v s_until cmd_ack);
// ^^^^^ variable.other.sv
//       ^^^^^^^^^^ keyword.other.until_with.sv
//                  ^^^^^^^ variable.other.sv
//                                ^^^^^ variable.other.sv
//                                      ^^^^^^^ keyword.other.s_until.sv
//                                              ^^^^^^^ variable.other.sv
endproperty

property drains;
  (eventually [2:8] wq_empty) and (s_eventually wq_empty) and (s_eventually [2:8] wq_empty);
// ^^^^^^^^^^ keyword.other.eventually.sv
//                                 ^^^^^^^^^^^^ keyword.other.s_eventually.sv
//                                                             ^^^^^^^^^^^^ keyword.other.s_eventually.sv
endproperty

property drains_forever;
  (s_eventually [4:$] wq_empty) and (always s_eventually wq_empty) and (s_eventually always wq_empty);
// ^^^^^^^^^^^^ keyword.other.s_eventually.sv
//                 ^ constant.numeric.dollar.sv
//                                   ^^^^^^ keyword.other.always.sv
//                                          ^^^^^^^^^^^^ keyword.other.s_eventually.sv
//                                                                      ^^^^^^^^^^^^ keyword.other.s_eventually.sv
//                                                                                   ^^^^^^ keyword.other.always.sv
endproperty

property drains_bad;
  eventually [4:$] wq_empty; // Illegal, eventually needs a bounded range
//^^^^^^^^^^ keyword.other.eventually.sv
endproperty

property rd_unless_reset;
  rd_req ##2 rd_q [*2] |-> sync_reject_on(rst_i) data_v [->4];
//^^^^^^ variable.other.sv
//           ^^^^ variable.other.sv
//                         ^^^^^^^^^^^^^^ keyword.control.sync_reject_on.sv
//                                        ^^^^^ variable.other.sv
//                                               ^^^^^^ variable.other.sv
endproperty

property aborts_combined;
  (accept_on(ref_q) rd_unless_reset) and
// ^^^^^^^^^ keyword.control.accept_on.sv
//           ^^^^^ variable.other.sv
//                  ^^^^^^^^^^^^^^^ variable.other.sv
//                                   ^^^ keyword.other.and.sv
  (reject_on(rst_i) hold_until_ack) or
// ^^^^^^^^^ keyword.control.reject_on.sv
//           ^^^^^ variable.other.sv
//                  ^^^^^^^^^^^^^^ variable.other.sv
//                                  ^^ keyword.other.or.sv
  not (accept_on(pre_q) drains) or
//^^^ keyword.other.not.sv
//     ^^^^^^^^^ keyword.control.accept_on.sv
//               ^^^^^ variable.other.sv
//                      ^^^^^^ variable.other.sv
  accept_on(cal_err) reject_on(rst_i) powered_up;
//^^^^^^^^^ keyword.control.accept_on.sv
//          ^^^^^^^ variable.other.sv
//                   ^^^^^^^^^ keyword.control.reject_on.sv
//                             ^^^^^ variable.other.sv
//                                    ^^^^^^^^^^ variable.other.sv
endproperty

property refresh_rate(bit [2:0] rate);
  case (rate)
//^^^^ keyword.control.case.sv
    3'd1 : ref_req |-> ref_ack;
//         ^^^^^^^ variable.other.sv
//                     ^^^^^^^ variable.other.sv
    3'd2, 3'd3 : ref_req ##1 ref_ack;
//               ^^^^^^^ variable.other.sv
//                           ^^^^^^^ variable.other.sv
    3'd4 : ref_req |=> ##2 ref_ack;
//         ^^^^^^^ variable.other.sv
//                         ^^^^^^^ variable.other.sv
    3'd7 : ref_ack [*2] ##1 ref_req;
//         ^^^^^^^ variable.other.sv
//                          ^^^^^^^ variable.other.sv
    default: 1'b1; // other rates are not checked
  endcase
endproperty

property col_access;
  @(negedge mclk) disable iff (rst_i || ref_q) not (cas_q ##1 rd_q [*2] ##1 wr_q);
//                ^^^^^^^ keyword.control.disable.sv
//                        ^^^ keyword.control.iff.sv
//                             ^^^^^ variable.other.sv
//                                      ^^^^^ variable.other.sv
//                                             ^^^ keyword.other.not.sv
//                                                  ^^^^^ variable.other.sv
//                                                            ^^^^ variable.other.sv
//                                                                          ^^^^ variable.other.sv
endproperty

property after_precharge;
  @(posedge mclk) pre_q [*2:3] |-> ((ref_q |=> !act_q) and (##[2:4] act_q)) or (s_eventually idle);
//                ^^^^^ variable.other.sv
//                                   ^^^^^ variable.other.sv
//                                              ^^^^^ variable.other.sv
//                                                     ^^^ keyword.other.and.sv
//                                                                  ^^^^^ variable.other.sv
//                                                                          ^^ keyword.other.or.sv
//                                                                                           ^^^^ variable.other.sv
endproperty

property turn_around(cur, nxt);
  cur ##3 nxt;
//^^^ variable.other.sv
//        ^^^ variable.other.sv
endproperty

property column_cmd;
  @(posedge mclk)
  (rd_q || wr_q) [=2] ##1 cas_q |=>
// ^^^^ variable.other.sv
//         ^^^^ variable.other.sv
//                        ^^^^^ variable.other.sv
    if (wr_q)
//  ^^ keyword.control.if.sv
//      ^^^^ variable.other.sv
      (dm_v |-> ##1 dq_v)
//     ^^^^ variable.other.sv
//                  ^^^^ variable.other.sv
    else // a read
//  ^^^^ keyword.control.else.sv
      !dm_v ;
//     ^^^^ variable.other.sv
endproperty

property column_cmd_named;
  @(negedge mclk) cas_q ##2 wr_q |->
    if (dm_v) turn_around(wr_q, dq_v)
//  ^^ keyword.control.if.sv
    else turn_around(rd_q, dq_v);
//  ^^^^ keyword.control.else.sv
endproperty

sequence burst(first, mid, last);
//       ^^^^^ entity.name.type.sv
//             ^^^^^ variable.other.sv
//                    ^^^ variable.other.sv
//                         ^^^^ variable.other.sv
  @(posedge phy_clk) $changed(first) ##2 mid [*3] ##1 last;
//                   ^^^^^^^^ entity.name.function.sv
//                            ^^^^^ variable.other.sv
//                                       ^^^ variable.other.sv
//                                                    ^^^^ variable.other.sv
endsequence

sequence rd_burst_seen;
  @(posedge mclk) cas_q ##[1:3] burst(dqs_q, dq_v, dq_last).matched [->2] ##0 !cas_q;
//                ^^^^^ variable.other.sv
//                                                                             ^^^^^ variable.other.sv
endsequence

sequence cfg_then_train;
  @(posedge pclk) cfg_wr ##1 @(posedge phy_clk) train_req ##0 @(negedge phy_clk) !idle;
//                ^^^^^^ variable.other.sv
//                                              ^^^^^^^^^ variable.other.sv
//                                                                                ^^^^ variable.other.sv
endsequence

property train_after_cfg;
  cfg_then_train;
endproperty

property train_twice;
  cfg_then_train |=> cfg_then_train;
endproperty

property lock_follows;
  @(posedge pclk) cfg_wr ##1 @(posedge phy_clk) train_req |=> @(negedge phy_clk) locked;
endproperty

property lock_in_phy_domain;
  @(posedge pclk) cfg_wr ##2 cfg_ack |-> !idle ##1 @(posedge phy_clk) locked;
endproperty

property lock_or_retry;
  @(posedge pclk) cfg_wr |->
  if (cfg_ack)
//^^ keyword.control.if.sv
//    ^^^^^^^ variable.other.sv
    (1 |=> @(negedge phy_clk) locked)
//                            ^^^^^^ variable.other.sv
  else
//^^^^ keyword.control.else.sv
    cfg_nak ##1 @(posedge phy_clk) train_req ;
endproperty

initial pwr_seq: assume property( @(posedge mclk) rst_i [*3:6] ##1 !rst_i |=> always pwr_ok);
close_ok: assert property(close_in_time);
//                        ^^^^^^^^^^^^^ variable.other.sv
act_seen: cover property (@(posedge mclk) ref_done ##1 bank_free #-# act_then_rd);
//                                        ^^^^^^^^ variable.other.sv
//                                                     ^^^^^^^^^ variable.other.sv
//                                                               ^^^ keyword.operator.property.sv
//                                                                   ^^^^^^^^^^^ variable.other.sv
rf_ok: assert property(refresh_follows);
//                     ^^^^^^^^^^^^^^^ variable.other.sv
act_ok: assert property (@(posedge mclk) $rose(bank_free) |=> act_then_rd);
//                                             ^^^^^^^^^ variable.other.sv
//                                                            ^^^^^^^^^^^ variable.other.sv
assert property (@(posedge mclk) wr_req |=> reject_on(rst_i) wr_ack [->1]);
//                               ^^^^^^ variable.other.sv
//                                          ^^^^^^^^^ keyword.control.reject_on.sv
//                                                    ^^^^^ variable.other.sv
//                                                           ^^^^^^ variable.other.sv
cover property (@(mclk) wr_req ##1 !rst_i throughout dq_v [->4]);
//                      ^^^^^^ variable.other.sv
//                                  ^^^^^ variable.other.sv
//                                        ^^^^^^^^^^ keyword.other.throughout.sv
//                                                   ^^^^ variable.other.sv

// Every bounded temporal operator takes its range as a cycle range, not as a
// dimension (LRM 16.12.11, 16.12.13)
property bounded_ops;
  eventually [1:3] a and
//^^^^^^^^^^ keyword.other.eventually.sv
//           ^ punctuation.section.brackets.begin.sv - meta.dimension.sv
//            ^ constant.numeric.integer.sv - meta.dimension.sv
//              ^ constant.numeric.integer.sv - meta.dimension.sv
//               ^ punctuation.section.brackets.end.sv - meta.dimension.sv
  nexttime [2] a and
//^^^^^^^^ keyword.other.nexttime.sv
//         ^ punctuation.section.brackets.begin.sv - meta.dimension.sv
  always [1:3] a and
//^^^^^^ keyword.other.always.sv
//       ^ punctuation.section.brackets.begin.sv - meta.dimension.sv
  s_eventually [1:$] a;
//^^^^^^^^^^^^ keyword.other.s_eventually.sv
//             ^ punctuation.section.brackets.begin.sv - meta.dimension.sv
endproperty

// An assertion header whose parenthesis starts on a later line keeps its
// parenthesis, and ends at the parenthesis that closes it
module assertion_paren_on_next_line;
  assert property
//^^^^^^ keyword.control.assert.sv
    (p);
//  ^ punctuation.section.group.begin.sv
//    ^ punctuation.section.group.end.sv
  always_comb y = 1;
//              ^ keyword.operator.assignment.sv
  assume property
//^^^^^^ keyword.control.assume.sv
    (p);
//  ^ punctuation.section.group.begin.sv
  always_comb y = 1;
//              ^ keyword.operator.assignment.sv
  cover property
//^^^^^ keyword.control.cover.sv
    (p);
//  ^ punctuation.section.group.begin.sv
  always_comb y = 1;
//              ^ keyword.operator.assignment.sv
  cover sequence
//^^^^^ keyword.control.cover.sv
    (@(posedge clk) disable iff
//                  ^^^^^^^ keyword.control.disable.sv
      (rst) a ##1 b);
//    ^ punctuation.section.group.begin.sv
//        ^ punctuation.section.group.end.sv
//          ^ variable.other.sv
  always_comb y = 1;
//              ^ keyword.operator.assignment.sv
  restrict property
//^^^^^^^^ keyword.control.restrict.sv
    (p);
//  ^ punctuation.section.group.begin.sv
  always_comb y = 1;
//              ^ keyword.operator.assignment.sv

  initial begin
    expect
//  ^^^^^^ keyword.control.expect.sv
      (p);
//    ^ punctuation.section.group.begin.sv
    x = 1;
//    ^ keyword.operator.assignment.sv
    assert
      (a);
//    ^ meta.assert-statement.sv punctuation.section.group.begin.sv
    x = 1;
//    ^ keyword.operator.assignment.sv
    assert #0
      (a);
//    ^ meta.assert-statement.sv punctuation.section.group.begin.sv
    x = 1;
//    ^ keyword.operator.assignment.sv
    assert final
      (a);
//    ^ meta.assert-statement.sv punctuation.section.group.begin.sv
    x = 1;
//    ^ keyword.operator.assignment.sv
    assume
      (a);
//    ^ meta.assume-statement.sv punctuation.section.group.begin.sv
    x = 1;
//    ^ keyword.operator.assignment.sv
    assume #0
      (a);
//    ^ meta.assume-statement.sv punctuation.section.group.begin.sv
    x = 1;
//    ^ keyword.operator.assignment.sv
    assume final
      (a);
//    ^ meta.assume-statement.sv punctuation.section.group.begin.sv
    x = 1;
//    ^ keyword.operator.assignment.sv
    cover
      (a);
//    ^ meta.cover-statement.sv punctuation.section.group.begin.sv
    x = 1;
//    ^ keyword.operator.assignment.sv
    cover #0
      (a);
//    ^ meta.cover-statement.sv punctuation.section.group.begin.sv
    x = 1;
//    ^ keyword.operator.assignment.sv
    cover final
      (a);
//    ^ meta.cover-statement.sv punctuation.section.group.begin.sv
    x = 1;
//    ^ keyword.operator.assignment.sv
  end
endmodule

property disable_iff_paren_on_next_line;
  @(posedge clk) disable iff
//               ^^^^^^^ keyword.control.disable.sv
    (rst) a;
//  ^ meta.property-spec.sv punctuation.section.group.begin.sv
//      ^ meta.property-spec.sv punctuation.section.group.end.sv
//        ^ variable.other.sv - meta.property-spec.sv
endproperty

property strong_paren_on_next_line;
  strong
//^^^^^^ keyword.other.strong.sv
    (a ##1 b);
//  ^ punctuation.section.group.begin.sv
//          ^ punctuation.section.group.end.sv
endproperty

property weak_paren_on_next_line;
  weak
//^^^^ keyword.other.weak.sv
    (a ##1 b);
//  ^ punctuation.section.group.begin.sv
//          ^ punctuation.section.group.end.sv
endproperty

property first_match_paren_on_next_line;
  first_match
//^^^^^^^^^^^ keyword.other.first_match.sv
    (a ##1 b);
//  ^ punctuation.section.group.begin.sv
//          ^ punctuation.section.group.end.sv
endproperty

property abort_paren_on_next_line;
  accept_on
//^^^^^^^^^ keyword.control.accept_on.sv
    (a) reject_on
//  ^ punctuation.section.group.begin.sv
//      ^^^^^^^^^ keyword.control.reject_on.sv
    (b) sync_accept_on
//  ^ punctuation.section.group.begin.sv
//      ^^^^^^^^^^^^^^ keyword.control.sync_accept_on.sv
    (c) sync_reject_on
//  ^ punctuation.section.group.begin.sv
//      ^^^^^^^^^^^^^^ keyword.control.sync_reject_on.sv
    (d) e;
//  ^ punctuation.section.group.begin.sv
endproperty

property if_paren_on_next_line;
  @(posedge clk) a |-> if
//                     ^^ keyword.control.if.sv
    (b) c else d;
//  ^ punctuation.section.group.begin.sv
//    ^ punctuation.section.group.end.sv
//        ^^^^ keyword.control.else.sv
endproperty

property case_paren_on_next_line;
  case
//^^^^ keyword.control.case.sv
    (a)
//  ^ punctuation.section.group.begin.sv
//    ^ punctuation.section.group.end.sv
    1 : b;
//    ^ punctuation.separator.colon.sv
    default : c;
//  ^^^^^^^ keyword.control.default.sv
  endcase
//^^^^^^^ keyword.control.endcase.sv
endproperty

// A property inside a parenthesis may hold its own if, else and case, which
// do not end the parenthesis
module property_keywords_in_parenthesis;
  assert property (@(posedge clk) a |-> if (b) c else d);
//                ^ punctuation.section.group.begin.sv
//                                      ^^ keyword.control.if.sv - meta.conditional-statement.sv
//                                               ^^^^ keyword.control.else.sv
//                                                     ^ punctuation.section.group.end.sv
  cover property ((a) |-> (if (b) c else d));
//                         ^^ keyword.control.if.sv - meta.conditional-statement.sv
//                                        ^ punctuation.section.group.end.sv
//                                         ^ punctuation.section.group.end.sv
  assume property (case (s) 0 : a; default : b; endcase);
//                 ^^^^ keyword.control.case.sv - meta.case-statement.sv
//                                              ^^^^^^^ keyword.control.endcase.sv
//                                                     ^ punctuation.section.group.end.sv
  always_comb y = 1;
//              ^ keyword.operator.assignment.sv
endmodule

// A cycle delay, a repetition and the range of a bounded operator are constant
// expressions, so a name in them is a constant (16.7, 16.9.2, 16.12.11)
property constant_delays;
  a ##w b ##(f(w)) c ##[w:(w)] d[*f(w)] ##1 e[=w] ##1 g[->w] |-> nexttime [f(w)] h;
//    ^ variable.other.constant.sv
//      ^ - variable.other.constant.sv
//             ^ variable.other.constant.sv
//                 ^ - variable.other.constant.sv
//                      ^ variable.other.constant.sv
//                         ^ variable.other.constant.sv
//                             ^ - variable.other.constant.sv
//                                  ^ variable.other.constant.sv
//                                          ^ - variable.other.constant.sv
//                                             ^ variable.other.constant.sv
//                                                        ^ variable.other.constant.sv
//                                                                           ^ variable.other.constant.sv
//                                                                               ^ - variable.other.constant.sv
endproperty

// A property that starts with a parenthesis may hold a sequence with its match
// items (16.10)
property match_item;
  int v;
  (a, v = b) |-> c == v;
//  ^ punctuation.separator.comma.sv
//      ^ keyword.operator.assignment.sv
endproperty

// A sequence in parentheses may assign its local variables after a comma
module sequence_match_items;
  sequence s;
    int v;
    (start, v = data, v += 1) ##1 (done == v);
//            ^ keyword.operator.assignment.sv
//                      ^^ keyword.operator.assignment.sv
//                                      ^^ keyword.operator.comparison.sv
  endsequence
endmodule

// implies joins two properties (16.12.8)
module property_implies;
  property p_implies;
    req implies ack;
//      ^^^^^^^ keyword.other.implies.sv
//              ^^^ variable.other.sv
  endproperty
endmodule
