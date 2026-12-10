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
