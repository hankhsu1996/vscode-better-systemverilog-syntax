// SYNTAX TEST "source-text.sv"

// Pulse limit with a space before the semicolon
specify
  specparam PATHPULSE$ = (1, 2) ;
//                              ^ punctuation.terminator.semicolon.sv
  specparam t_rise = 1;
//^^^^^^^^^ storage.modifier.specparam.sv
endspecify

// A state-dependent path whose condition starts on a later line keeps its
// parenthesis, and ends at the parenthesis that closes it
specify
  if
//^^ keyword.control.if.sv
    (en) (a => b) = 1;
//  ^ meta.state-dependent-path-declaration.sv punctuation.section.group.begin.sv
//     ^ meta.state-dependent-path-declaration.sv punctuation.section.group.end.sv
//       ^ punctuation.section.group.begin.sv - meta.state-dependent-path-declaration.sv
  specparam t_fall = 1;
//^^^^^^^^^ storage.modifier.specparam.sv
endspecify

// Every kind of path description starts with "(", so one region reads them
// all, and its scope names none of them
specify
  (a *> b) = 1;
//^^^^^^^^ meta.path-description.sv
//   ^^ keyword.operator.full-path.sv
  (a => b) = 1;
//^^^^^^^^ meta.path-description.sv
//   ^^ keyword.operator.parallel-path.sv
  (posedge clk *> (q : d)) = 1;
//^^^^^^^^^^^^^^^^^^^^^^^^ meta.path-description.sv
//                   ^ punctuation.separator.colon.sv
endspecify

// A path delay, a specparam's value, a pulse limit, the index of a terminal or
// of a delayed signal, and the threshold and flags of a timing check are
// constant expressions, so a name in them is a constant. The condition of a
// path is a module path expression, and the notifier a variable.
specify
  specparam t2 = f(t1) + (t1);
//                 ^^ variable.other.constant.sv
//                        ^^ variable.other.constant.sv
  (a[w] => y) = (f(t1), (t2));
//   ^ variable.other.constant.sv
//                 ^^ variable.other.constant.sv
//                       ^^ variable.other.constant.sv
  if ((a & b) | c) (a => y) = 1;
//    ^ meta.parenthesis.sv punctuation.section.group.begin.sv
//     ^ variable.other.sv
//                 ^ - meta.parenthesis.sv
  $setuphold(posedge clk, d, 1, 1, n, , , dclk[w], dd[w]);
//                                             ^ variable.other.constant.sv
//                                                    ^ variable.other.constant.sv
  specparam PATHPULSE$ = (r, e);
//                        ^ variable.other.constant.sv
//                           ^ variable.other.constant.sv
  specparam PATHPULSE$a$y = r;
//                          ^ variable.other.constant.sv
  $width(posedge clk, 10, th, n);
//                        ^^ variable.other.constant.sv
//                            ^ variable.other.sv
  $timeskew(posedge a, negedge b, 5, n, ef, ra);
//                                   ^ variable.other.sv
//                                      ^^ variable.other.constant.sv
//                                          ^^ variable.other.constant.sv
  $fullskew(posedge a, negedge b, 5, 6, n, ef, ra);
//                                      ^ variable.other.sv
//                                         ^^ variable.other.constant.sv
//                                             ^^ variable.other.constant.sv
endspecify
