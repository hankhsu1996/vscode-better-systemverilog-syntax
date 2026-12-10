// SYNTAX TEST "source-text.sv"

/*
:name: block_keyword_as_operand
:description: a block keyword used as an operand must not open a block
:tags: 9.6.1 9.6.3
*/

module process_control;

  int counter;
  logic done;

  // LRM 9.6.3: the fork in "disable fork" is the statement's operand, not the
  // start of a fork-join block, so everything after it keeps its scopes.
  initial begin
    disable fork;
//  ^^^^^^^ keyword.control.disable.sv
//          ^^^^ keyword.control.fork.sv
    counter = 42;
//  ^^^^^^^ variable.other.sv
  end
//^^^ keyword.control.end.sv

  // LRM 9.6.1: the same shape with wait
  initial begin
//^^^^^^^ keyword.control.initial.sv
    wait fork;
//  ^^^^ keyword.control.wait.sv
//       ^^^^ keyword.control.fork.sv
    done = 1'b1;
//  ^^^^ variable.other.sv
  end
//^^^ keyword.control.end.sv

  // The other two disable forms name an identifier, not a keyword
  initial begin
//^^^^^^^ keyword.control.initial.sv
    disable collect;
//  ^^^^^^^ keyword.control.disable.sv
//          ^^^^^^^ variable.other.sv
    counter = 0;
  end
//^^^ keyword.control.end.sv

  // A real fork-join block still opens one
  initial begin
//^^^^^^^ keyword.control.initial.sv
    fork
//  ^^^^ keyword.control.fork.sv
      #5 counter = 1;
    join_none
//  ^^^^^^^^^ keyword.control.join_none.sv
    done = 1'b0;
//  ^^^^ variable.other.sv
  end
//^^^ keyword.control.end.sv

  // A wait or an intra-assignment repeat whose parenthesis starts on a later
  // line still ends at the parenthesis that closes it
  initial begin
    wait
//  ^^^^ keyword.control.wait.sv
      (done);
//    ^ punctuation.section.group.begin.sv - meta.parenthesis.sv
//         ^ punctuation.section.group.end.sv - meta.parenthesis.sv
    counter = 1;
//          ^ keyword.operator.assignment.sv
    counter = repeat
//            ^^^^^^ keyword.control.repeat.sv
      (2) @(posedge clk) 1;
//    ^ punctuation.section.group.begin.sv - meta.parenthesis.sv
//      ^ punctuation.section.group.end.sv - meta.parenthesis.sv
    done = 1'b1;
//       ^ keyword.operator.assignment.sv
  end

  // LRM 9.4.2: an event expression in parentheses is still an event
  // expression, so "or" and "iff" in it are operators
  always @((posedge clk or negedge rst) iff enable) counter = 0;
//          ^^^^^^^ keyword.other.posedge.sv
//                      ^^ keyword.other.or.sv
//                                    ^ punctuation.section.group.end.sv
//                                      ^^^ keyword.control.iff.sv
//                                                  ^^^^^^^ variable.other.sv - meta.event-control.sv
  initial done = 1'b0;
//^^^^^^^ keyword.control.initial.sv

endmodule
