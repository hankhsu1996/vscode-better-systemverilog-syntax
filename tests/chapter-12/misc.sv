// SYNTAX TEST "source-text.sv"

// Real-world patterns for chapter 12 (procedural programming statements)

module test;
  typedef struct {
    int field_1;
    int field_2;
  } my_struct_t;

  // Return with assignment pattern
  function my_struct_t get_struct(input int a);
    return '{ field_1: a, field_2: 0 };
//  ^^^^^^ keyword.control.return.sv
  endfunction

  // Return in case statement
  function my_struct_t case_return(input int sel);
    case (sel)
      0: return '{ field_1: 0, field_2: 1 };
//       ^^^^^^ keyword.control.return.sv
      default: return '{ default: 0 };
//             ^^^^^^ keyword.control.return.sv
    endcase
  endfunction

  // Subroutine call as the single-statement body of a control-flow statement,
  // i.e. immediately after the closing paren of the condition.
  initial begin
    if (flag) do_thing();
//            ^^^^^^^^ entity.name.function.sv
    else do_other();
//       ^^^^^^^^ entity.name.function.sv
    while (flag) do_thing();
//               ^^^^^^^^ entity.name.function.sv
    foreach (arr[i]) do_thing();
//                   ^^^^^^^^ entity.name.function.sv
    repeat (3) do_thing();
//             ^^^^^^^^ entity.name.function.sv
  end

  always @(posedge clk) do_thing();
//                      ^^^^^^^^ entity.name.function.sv
endmodule

// A statement header whose parenthesis starts on a later line keeps its
// parenthesis, and ends at the parenthesis that closes it
module header_paren_on_next_line;
  initial begin
    if
//  ^^ keyword.control.if.sv
      (a) x = 1;
//    ^ meta.conditional-statement.sv punctuation.section.group.begin.sv
//      ^ meta.conditional-statement.sv punctuation.section.group.end.sv
//        ^ variable.other.sv - meta.conditional-statement.sv
    y = 1;
//    ^ keyword.operator.assignment.sv
    if // the condition follows
      (a) x = 1;
//    ^ meta.conditional-statement.sv punctuation.section.group.begin.sv
    y = 1;
//    ^ keyword.operator.assignment.sv
    case
//  ^^^^ keyword.control.case.sv
      (a)
//    ^ meta.case-statement-header.sv punctuation.section.group.begin.sv
//      ^ punctuation.section.group.end.sv
      1: y = 1;
//     ^ meta.case-statement-body.sv punctuation.separator.colon.sv
//         ^ keyword.operator.assignment.sv
    endcase
//  ^^^^^^^ keyword.control.endcase.sv
    repeat
//  ^^^^^^ keyword.control.repeat.sv
      (2) x = 1;
//    ^ meta.loop-statement.sv punctuation.section.group.begin.sv
//      ^ meta.loop-statement.sv punctuation.section.group.end.sv
    y = 1;
//    ^ keyword.operator.assignment.sv
    while
//  ^^^^^ keyword.control.while.sv
      (a) x = 1;
//    ^ meta.loop-statement.sv punctuation.section.group.begin.sv
//      ^ meta.loop-statement.sv punctuation.section.group.end.sv
    y = 1;
//    ^ keyword.operator.assignment.sv
    for
//  ^^^ keyword.control.for.sv
      (int i = 0; i < 2; i++) x = 1;
//    ^ meta.for.sv punctuation.section.group.begin.sv
//                          ^ meta.for.sv punctuation.section.group.end.sv
    y = 1;
//    ^ keyword.operator.assignment.sv
    foreach
//  ^^^^^^^ keyword.control.foreach.sv
      (arr[i]) x = 1;
//    ^ meta.loop-statement.sv punctuation.section.group.begin.sv
//           ^ meta.loop-statement.sv punctuation.section.group.end.sv
    y = 1;
//    ^ keyword.operator.assignment.sv
    do x = 1; while
//            ^^^^^ keyword.control.while.sv
      (a);
//    ^ meta.loop-statement.sv punctuation.section.group.begin.sv
    y = 1;
//    ^ keyword.operator.assignment.sv
  end
endmodule
