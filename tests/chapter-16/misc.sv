// SYNTAX TEST "source-text.sv"

// 16.12.2
property p3;
  b ##1 c;
//^ variable.other.sv
//      ^ variable.other.sv
endproperty
c1: cover property (@(posedge clk) a #-# p3);
//                                 ^ variable.other.sv
//                                       ^^ variable.other.sv
a1: assert property (@(posedge clk) a |-> p3);
//                                  ^ variable.other.sv
//                                        ^^ variable.other.sv

// 16.12.7
let ready_exp = (irdy == 0) && ($fell(trdy) || $fell(stop));
//  ^^^^^^^^^ entity.name.function.sv
//               ^^^^ variable.other.sv
//                                    ^^^^ variable.other.sv
//                                                   ^^^^ variable.other.sv
property data_end;
//       ^^^^^^^^ entity.name.type.sv
  @(posedge mclk)
//          ^^^^ variable.other.sv
  $rose(data_phase) |-> ##[1:5] ready_exp;
//      ^^^^^^^^^^ variable.other.sv
//                              ^^^^^^^^^ variable.other.sv
endproperty
a1: assert property(data_end);
//                  ^^^^^^^^ variable.other.sv



let data_end_exp = data_phase && ready_exp;
//  ^^^^^^^^^^^^ entity.name.function.sv
property data_end_rule1;
//       ^^^^^^^^^^^^^^ entity.name.type.sv
  @(posedge mclk)
  data_end_exp |-> ##[1:2] $rose(frame) ##1 $rose(irdy);
//^^^^^^^^^^^^ variable.other.sv
//                               ^^^^^ variable.other.sv
//                                                ^^^^ variable.other.sv
endproperty
a2: assert property(data_end_rule1);
//                  ^^^^^^^^^^^^^^ variable.other.sv


property write_to_addr;
//       ^^^^^^^^^^^^^ entity.name.type.sv
  (write_en & data_valid) ##0
// ^^^^^^^^ variable.other.sv
//            ^^^^^^^^^^ variable.other.sv
  (write_en && (retire_address[0:4]==addr)) [*2] |->
// ^^^^^^^^ variable.other.sv
//              ^^^^^^^^^^^^^^ variable.other.sv
//                                   ^^^^ variable.other.sv
  ##[3:8] write_en && !data_valid &&(write_address[0:4]==addr);
//        ^^^^^^^^ variable.other.sv
//                     ^^^^^^^^^^ variable.other.sv
//                                   ^^^^^^^^^^^^^ variable.other.sv
//                                                       ^^^^ variable.other.sv
endproperty


property write_to_addr_nested;
  (write_en & data_valid) |->
  (write_en && (retire_address[0:4]==addr)) [*2] |->
  ##[3:8] write_en && !data_valid && (write_address[0:4]==addr);
endproperty


// 16.12.9
property p1;
  ##[0:5] done #-# always !rst;
//        ^^^^ variable.other.sv
//                 ^^^^^^ keyword.other.always.sv
//                         ^^^ variable.other.sv
endproperty
property p2;
  ##[0:5] done #=# always !rst;
//        ^^^^ variable.other.sv
//                 ^^^^^^ keyword.other.always.sv
//                         ^^^ variable.other.sv
endproperty


// 16.12.10
property p1;
  nexttime a;
//^^^^^^^^ keyword.other.nexttime.sv
endproperty

property p2;
  s_nexttime a;
//^^^^^^^^^^ keyword.other.s_nexttime.sv
endproperty

property p3;
  nexttime always a;
//^^^^^^^^ keyword.other.nexttime.sv
//         ^^^^^^ keyword.other.always.sv
endproperty

property p4;
  s_nexttime always a;
//^^^^^^^^^^ keyword.other.s_nexttime.sv
//           ^^^^^^ keyword.other.always.sv
endproperty

property p5;
  nexttime s_eventually a;
//^^^^^^^^ keyword.other.nexttime.sv
//         ^^^^^^^^^^^^ keyword.other.s_eventually.sv
endproperty

property p6;
  s_nexttime s_eventually a;
//^^^^^^^^^^ keyword.other.s_nexttime.sv
//           ^^^^^^^^^^^^ keyword.other.s_eventually.sv
endproperty

property p7;
  nexttime[2] a;
//^^^^^^^^ keyword.other.nexttime.sv
//         ^ constant.numeric.integer.sv
endproperty

property p8;
  s_nexttime[2] a;
//^^^^^^^^^^ keyword.other.s_nexttime.sv
//           ^ constant.numeric.integer.sv
endproperty


// 16.12.11
initial a1: assume property( @(posedge clk) reset[*5] #=# always !reset);
property p1;
  a ##1 b |=> always c;
//^ variable.other.sv
//      ^ variable.other.sv
//            ^^^^^^ keyword.other.always.sv
endproperty

property p2;
  always [2:5] a;
//^^^^^^ keyword.other.always.sv
endproperty

property p3;
  s_always [2:5] a;
//^^^^^^^^ keyword.other.s_always.sv
endproperty

property p4;
  always [2:$] a;
//^^^^^^ keyword.other.always.sv
//          ^ constant.numeric.dollar.sv
endproperty

property p5;
  s_always [2:$] a; // Illegal
//^^^^^^^^ keyword.other.s_always.sv
endproperty


// 16.12.12
property p1;
  a until b;
//^ variable.other.sv
//  ^^^^^ keyword.other.until.sv
//        ^ variable.other.sv
endproperty

property p2;
  a s_until b;
//^ variable.other.sv
//  ^^^^^^^ keyword.other.s_until.sv
//          ^ variable.other.sv
endproperty

property p3;
  a until_with b;
//^ variable.other.sv
//  ^^^^^^^^^^ keyword.other.until_with.sv
//             ^ variable.other.sv
endproperty

property p4;
  a s_until_with b;
//^ variable.other.sv
//  ^^^^^^^^^^^^ keyword.other.s_until_with.sv
//               ^ variable.other.sv
endproperty


// 16.12.13
property p1;
  s_eventually a;
//^^^^^^^^^^^^ keyword.other.s_eventually.sv
endproperty

property p2;
  s_eventually always a;
//^^^^^^^^^^^^ keyword.other.s_eventually.sv
//             ^^^^^^ keyword.other.always.sv
endproperty

property p3;
  always s_eventually a;
//^^^^^^ keyword.other.always.sv
//       ^^^^^^^^^^^^ keyword.other.s_eventually.sv
endproperty

property p4;
  eventually [2:5] a;
//^^^^^^^^^^ keyword.other.eventually.sv
endproperty

property p5;
  s_eventually [2:5] a;
//^^^^^^^^^^^^ keyword.other.s_eventually.sv
endproperty

property p6;
  eventually [2:$] a; // Illegal
//^^^^^^^^^^ keyword.other.eventually.sv
endproperty

property p7;
  s_eventually [2:$] a;
//^^^^^^^^^^^^ keyword.other.s_eventually.sv
//                ^ constant.numeric.dollar.sv
endproperty

// 16.12.14
assert property (@(clk) go ##1 get[*2] |-> reject_on(stop) put[->2]);
//                      ^^ variable.other.sv
//                             ^^^ variable.other.sv
//                                         ^^^^^^^^^ keyword.control.reject_on.sv
//                                                   ^^^^ variable.other.sv
//                                                         ^^^ variable.other.sv
assert property (@(clk) go ##1 get[*2] |-> sync_reject_on(stop) put[->2]);
//                      ^^ variable.other.sv
//                             ^^^ variable.other.sv
//                                         ^^^^^^^^^^^^^^ keyword.control.sync_reject_on.sv
//                                                        ^^^^ variable.other.sv
//                                                              ^^^ variable.other.sv

assert property (@(clk) go ##1 get[*2] |-> !stop throughout put[->2]);
//                      ^^ variable.other.sv
//                             ^^^ variable.other.sv
//                                          ^^^^ variable.other.sv
//                                               ^^^^^^^^^^ keyword.other.throughout.sv
//                                                          ^^^ variable.other.sv

property p; (accept_on(a) p1) and (reject_on(b) p2); endproperty
//           ^^^^^^^^^ keyword.control.accept_on.sv
//                     ^ variable.other.sv
//                        ^^ variable.other.sv
//                            ^^^ keyword.other.and.sv
//                                 ^^^^^^^^^ keyword.control.reject_on.sv
//                                           ^ variable.other.sv
//                                              ^^ variable.other.sv

property p; (accept_on(a) p1) or (reject_on(b) p2); endproperty
//           ^^^^^^^^^ keyword.control.accept_on.sv
//                     ^ variable.other.sv
//                        ^^ variable.other.sv
//                            ^^ keyword.other.or.sv
//                                ^^^^^^^^^ keyword.control.reject_on.sv
//                                          ^ variable.other.sv
//                                             ^^ variable.other.sv

property p; not (accept_on(a) p1); endproperty
//          ^^^ keyword.other.not.sv
//               ^^^^^^^^^ keyword.control.accept_on.sv
//                         ^ variable.other.sv
//                            ^^ variable.other.sv

property p; accept_on(a) reject_on(b) p1; endproperty
//          ^^^^^^^^^ keyword.control.accept_on.sv
//                    ^ variable.other.sv
//                       ^^^^^^^^^ keyword.control.reject_on.sv
//                                 ^ variable.other.sv


// 16.12.16
property p_delay(logic [1:0] delay);
  case (delay)
//^^^^ keyword.control.case.sv
    2'd0 : a && b;
//         ^ variable.other.sv
//              ^ variable.other.sv
    2'd1 : a ##2 b;
//         ^ variable.other.sv
//               ^ variable.other.sv
    2'd2 : a ##4 b;
//         ^ variable.other.sv
//               ^ variable.other.sv
    2'd3 : a ##8 b;
//         ^ variable.other.sv
//               ^ variable.other.sv
    default: 0; // cause a failure if delay has x or z values
  endcase
endproperty

// 16.12.20
property rule1;
  @(posedge clk) a |-> b ##1 c ##1 d;
//               ^ variable.other.sv
//                     ^ variable.other.sv
//                           ^ variable.other.sv
//                                 ^ variable.other.sv
endproperty

property rule2;
  @(clkev) disable iff (e) a |-> not(b ##1 c ##1 d);
//         ^^^^^^^ keyword.control.disable.sv
//                 ^^^ keyword.control.iff.sv
//                      ^ variable.other.sv
//                         ^ variable.other.sv
//                               ^^^ keyword.other.not.sv
//                                   ^ variable.other.sv
//                                         ^ variable.other.sv
//                                               ^ variable.other.sv
endproperty

property rule3;
  @(posedge clk) a[*2] |-> ((##[1:3] c) or (d |=> e));
//               ^ variable.other.sv
//                                   ^ variable.other.sv
//                                      ^^ keyword.other.or.sv
//                                          ^ variable.other.sv
//                                                ^ variable.other.sv
endproperty

property rule4;
  @(posedge clk) a[*2] |-> ((##[1:3] c) and (d |=> e));
//               ^ variable.other.sv
//                                   ^ variable.other.sv
//                                      ^^^ keyword.other.and.sv
//                                           ^ variable.other.sv
//                                                 ^ variable.other.sv
endproperty

property rule5;
  @(posedge clk)
  a ##1 (b || c)[->1] |->
//^ variable.other.sv
//       ^ variable.other.sv
//            ^ variable.other.sv
    if (b)
//  ^^ keyword.control.if.sv
//      ^ variable.other.sv
      (##1 d |-> e)
//         ^ variable.other.sv
//               ^ variable.other.sv
    else // c
//  ^^^^ keyword.control.else.sv
      f ;
//    ^ variable.other.sv
endproperty

property rule6(x,y);
  ##1 x |-> y;
//    ^ variable.other.sv
//          ^ variable.other.sv
endproperty

property rule5a;
  @(posedge clk)
  a ##1 (b || c)[->1] |->
    if (b)
      rule6(d,e)
    else // c
      f ;
endproperty


// 16.13.4 Examples
sequence mult_s;
  @(posedge clk) a ##1 @(posedge clk1) s1 ##1 @(posedge clk2) s2;
endsequence

property mult_p1;
  @(posedge clk) a ##1 @(posedge clk1) s1 ##1 @(posedge clk2) s2;
endproperty

property mult_p2;
  mult_s;
endproperty

property mult_p3;
  @(posedge clk) a ##1 @(posedge clk1) s1 |=> @(posedge clk2) s2;
endproperty

property mult_p6;
  mult_s |=> mult_s;
endproperty

property mult_p7;
  @(posedge clk) a ##1 b |-> c ##1 @(posedge clk1) d;
endproperty

property mult_p8;
  @(posedge clk) a ##1 b |->
  if (c)
    (1 |=> @(posedge clk1) d)
  else
    e ##1 @(posedge clk2) f ;
endproperty

// 16.13.5
sequence e1(a,b,c);
//       ^^ entity.name.type.sv
//          ^ variable.other.sv
//            ^ variable.other.sv
//              ^ variable.other.sv
  @(posedge clk) $rose(a) ##1 b ##1 c ;
//               ^^^^^ entity.name.function.sv
//                     ^ variable.other.sv
//                            ^ variable.other.sv
//                                  ^ variable.other.sv
endsequence

sequence e2;
  @(posedge sysclk) reset ##1 inst ##1 e1(ready,proc1,proc2).matched [->1]
//                  ^^^^^ variable.other.sv
//                            ^^^^ variable.other.sv
  ##1 branch_back;
//    ^^^^^^^^^^^ variable.other.sv
endsequence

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
