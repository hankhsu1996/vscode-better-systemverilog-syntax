// SYNTAX TEST "source-text.sv"

// Module paths in five small cells: a scan flip-flop, a register file, a
// two-input multiplexer, a logic unit with vector ports, and a pad driver.

module scan_flop (output q, qn, input d, si, se, clk);
  specify
    // The rising clock edge carries d to q unchanged, and inverted to qn.
    (posedge clk => (q +: d)) = (21, 18);
//  ^ punctuation.section.group.begin.sv
//   ^^^^^^^ keyword.other.posedge.sv
//           ^^^ variable.other.sv
//               ^^ keyword.operator.parallel-path.sv
//                  ^ punctuation.section.group.begin.sv
//                   ^ variable.other.sv
//                     ^ keyword.operator.polarity.sv
//                      ^ punctuation.separator.colon.sv
//                        ^ variable.other.sv
//                         ^ punctuation.section.group.end.sv
//                          ^ punctuation.section.group.end.sv
//                            ^ keyword.operator.assignment.sv
//                              ^ punctuation.section.group.begin.sv
//                               ^^ constant.numeric.integer.sv
//                                 ^ punctuation.separator.comma.sv
//                                   ^^ constant.numeric.integer.sv
//                                     ^ punctuation.section.group.end.sv
    (posedge clk => (qn -: d)) = (23, 20);
//                      ^ keyword.operator.polarity.sv
    // With scan enabled, a change on se lets si through to q.
    (se => (q : si)) = (9, 9);
//            ^ punctuation.separator.colon.sv
  endspecify
endmodule

module reg_file (rd, ra, wd, wclk, we, ld);
  input we, ld;
  input [1:0] wclk;
  input [2:0] ra;
  input [7:0] wd;
  output [7:0] rd;

  specify
    (wd => rd) = 11;
//  ^ punctuation.section.group.begin.sv
//   ^^ variable.other.sv
//      ^^ keyword.operator.parallel-path.sv
//         ^^ variable.other.sv
//           ^ punctuation.section.group.end.sv
//             ^ keyword.operator.assignment.sv
//               ^^ constant.numeric.integer.sv
    (ra, we *> rd) = 16;
//     ^ punctuation.separator.comma.sv
//          ^^ keyword.operator.full-path.sv
    (ld *> rd) = (5);

    // Each write clock loads one half of the file.
    (posedge wclk[0] => (rd[3:0] : wd)) = (10, 8);
    (negedge wclk[1] => (rd[7:4] -: wd)) = (13, 9);
//   ^^^^^^^ keyword.other.negedge.sv
//               ^ punctuation.section.brackets.begin.sv
//                ^ constant.numeric.integer.sv
//                 ^ punctuation.section.brackets.end.sv
//                               ^ keyword.operator.polarity.sv
    if (we && !ld)
//  ^^ keyword.control.if.sv
      (posedge wclk[0] => (rd[3:0] : wd)) = (12, 7);
//     ^^^^^^^ keyword.other.posedge.sv
    if (ld) (posedge wclk[0] => (rd[2] : wd)) = (6, 4);
    if (!we)
      (negedge wclk[1] => (rd[7:4]:wd)) = (15,10);
//                             ^ punctuation.separator.colon.sv
//                                ^ punctuation.separator.colon.sv
//                                 ^^ variable.other.sv
  endspecify
endmodule

module mux2_cell (y, a, b, s);
  output y;
  input a, b, s;
  specify
    specparam sel_dly = 5, dat_rise = 2, dat_fall = 3;
    if (s) (b => y) = dat_rise;
//  ^^ keyword.control.if.sv
//     ^ punctuation.section.group.begin.sv
//      ^ variable.other.sv
//       ^ punctuation.section.group.end.sv
    if (a ^ b) (s *> y) = (sel_dly, sel_dly + 1);
    ifnone (s *> y) = sel_dly;
//  ^^^^^^ keyword.control.ifnone.sv
    if (~s)(a => y) = (dat_rise, dat_fall);
//      ^ keyword.operator.bitwise.sv
//         ^ punctuation.section.group.begin.sv
  endspecify

  bufif1 u_pass_b (y, b, s);
  bufif0 u_pass_a (y, a, s);
endmodule

module logic_unit (input [7:0] a, b, input [1:0] fn, output [7:0] f, output zero);
  specify
    // fn 2'b10 passes a through, one bit of f per bit of a
    if (fn == 2'b10) (a => f) = (0.8, 0.9);
//                      ^^ keyword.operator.parallel-path.sv
    // the other codes mix both operands into every bit of f
    if (fn == 2'b01) (a, b *> f) = (2.25, 3.5);
//                         ^^ keyword.operator.full-path.sv
//                                        ^^^ constant.numeric.real.sv
    ifnone (a, b *> f) = (4.75, 4.75);
//  ^^^^^^ keyword.control.ifnone.sv
    (a, b, fn *> f, zero) = 30;
//   ^ variable.other.sv
//      ^ variable.other.sv
//         ^^ variable.other.sv
//            ^^ keyword.operator.full-path.sv
//               ^ variable.other.sv
//                  ^^^^ variable.other.sv
  endspecify
endmodule

module pad_driver (input a, oe, inv, output pad, pad_n);
  specify
    specparam a_dly = 3, oe_dly = 5, inv_dly = 4;
    (a +=> pad) = a_dly;
//     ^ keyword.operator.polarity.sv
//      ^^ keyword.operator.parallel-path.sv
    (oe +*> pad) = oe_dly;
//      ^ keyword.operator.polarity.sv
//       ^^ keyword.operator.full-path.sv
    (a -=> pad_n) = a_dly;
//     ^ keyword.operator.polarity.sv
//      ^^ keyword.operator.parallel-path.sv
    (oe -*> pad_n) = oe_dly;
//      ^ keyword.operator.polarity.sv
//       ^^ keyword.operator.full-path.sv
    // inv may flip either output, so its polarity is unknown.
    (inv => pad) = inv_dly;
//       ^^ keyword.operator.parallel-path.sv
    (inv *> pad_n) = inv_dly;
//       ^^ keyword.operator.full-path.sv
  endspecify
endmodule
