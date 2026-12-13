// SYNTAX TEST "source-text.sv"

// Pulse limits set by PATHPULSE$ specparams, and the pulse style and
// cancelled-schedule keywords that name the outputs they apply to.

module glitch_filter (input in_a, in_b, output out);
  specify
    // A path with no limits of its own rejects pulses shorter than 2.
    specparam PATHPULSE$ = 2;
//            ^^^^^^^^^^ variable.other.constant.sv
//                         ^ constant.numeric.integer.sv
    pulsestyle_ondetect out;
//  ^^^^^^^^^^^^^^^^^^^ keyword.other.pulsestyle_ondetect.sv
    (in_a *> out) = 8;
    (in_b => out) = (7, 9);
    specparam
      PATHPULSE$in_b$out = (2, 5),
//    ^^^^^^^^^^^^^^^^^^ variable.other.constant.sv
//                          ^ constant.numeric.integer.sv
//                             ^ constant.numeric.integer.sv
      PATHPULSE$in_a$out = (1, 3);
//    ^^^^^^^^^^^^^^^^^^ variable.other.constant.sv
//                          ^ constant.numeric.integer.sv
//                             ^ constant.numeric.integer.sv
  endspecify
endmodule

// Both outputs show a cancelled event as x, and go to x as soon as a bad
// pulse is detected.
module dual_out (output y, y_b, input p, r);
  specify
    showcancelled y, y_b;
//  ^^^^^^^^^^^^^ keyword.other.showcancelled.sv
//                ^ variable.other.sv
//                   ^^^ variable.other.sv
    pulsestyle_ondetect y_b, y;
//  ^^^^^^^^^^^^^^^^^^^ keyword.other.pulsestyle_ondetect.sv
//                      ^^^ variable.other.sv
//                           ^ variable.other.sv
    (p *> y, y_b) = (3, 4);
    (posedge r => (y +: p)) = 7;
  endspecify
endmodule

// Each output of the pair is named in its own declaration.
module inv_pair (input a, output z, zn);
  assign z = a;
  assign zn = ~a;

  specify
    pulsestyle_ondetect zn;
//  ^^^^^^^^^^^^^^^^^^^ keyword.other.pulsestyle_ondetect.sv
    showcancelled z;
//  ^^^^^^^^^^^^^ keyword.other.showcancelled.sv
    showcancelled zn;
//  ^^^^^^^^^^^^^ keyword.other.showcancelled.sv
    (a => z) = 2;
    (a *> zn) = (2, 1);
  endspecify
endmodule
