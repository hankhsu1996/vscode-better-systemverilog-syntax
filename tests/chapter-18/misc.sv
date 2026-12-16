// SYNTAX TEST "source-text.sv"

// std::randomize in task declaration
task my_task();
  int x;
  std::randomize(x) with {x > 0;};
//^^^ entity.name.namespace.sv
//   ^^ punctuation.separator.scope-resolution.sv
//     ^^^^^^^^^ entity.name.function.sv
//               ^ variable.other.sv
//                  ^^^^ keyword.other.with.sv
//                        ^ variable.other.sv
endtask

// Constraint if-else with braces (not covered in LRM examples)
class test_constraint_braces;
    rand int a, b, c;

    // if with braces on same line
    constraint c1 {
        if (a > 0) { b == 1; }
//      ^^ keyword.control.if.sv
//                 ^ punctuation.section.braces.begin.sv
//                   ^ variable.other.sv
//                           ^ punctuation.section.braces.end.sv
    }

    // if-else both with braces
    constraint c2 {
        if (a > 0) {
//      ^^ keyword.control.if.sv
//                 ^ punctuation.section.braces.begin.sv
            b == 1;
        } else {
//      ^ punctuation.section.braces.end.sv
//        ^^^^ keyword.control.else.sv
//             ^ punctuation.section.braces.begin.sv
            b == 2;
        }
//      ^ punctuation.section.braces.end.sv
    }

    // if with brace on next line
    constraint c3 {
        if (a > 0)
//      ^^ keyword.control.if.sv
        {
//      ^ punctuation.section.braces.begin.sv
            b == 1;
        }
//      ^ punctuation.section.braces.end.sv
    }

    // nested if-else with braces
    constraint c4 {
        if (a > 0) {
//      ^^ keyword.control.if.sv
            if (b > 0) {
//          ^^ keyword.control.if.sv
                c == 1;
            } else {
//            ^^^^ keyword.control.else.sv
                c == 2;
            }
        }
    }
//  ^ meta.class-constraint.sv punctuation.section.braces.end.sv

    // soft constraint with if-else and braces
    constraint c5 {
        soft a > 0;
//      ^^^^ keyword.other.soft.sv
//           ^ variable.other.sv
        if (a > 0) {
//      ^^ keyword.control.if.sv
            soft b == 1;
//          ^^^^ keyword.other.soft.sv
        } else {
//        ^^^^ keyword.control.else.sv
            soft b == 2;
//          ^^^^ keyword.other.soft.sv
        }
    }

    // soft with hierarchical path
    constraint c5a {
        soft obj.value > 0;
//      ^^^^ keyword.other.soft.sv
//           ^^^ variable.other.sv
//              ^ punctuation.accessor.dot.sv
//               ^^^^^ variable.other.sv
        soft this.count > 0;
//      ^^^^ keyword.other.soft.sv
//           ^^^^ variable.language.this.sv
//               ^ punctuation.accessor.dot.sv
//                ^^^^^ variable.other.sv
        soft super.limit == 10;
//      ^^^^ keyword.other.soft.sv
//           ^^^^^ variable.language.super.sv
    }

    // solve...before (only valid at constraint block level, not inside constraint_set)
    constraint c6 {
        solve a before b;
//      ^^^^^ keyword.control.solve.sv
//            ^ variable.other.sv
//              ^^^^^^ keyword.control.before.sv
//                     ^ variable.other.sv
        solve foo.bar before foo.baz;
//      ^^^^^ keyword.control.solve.sv
//            ^^^ variable.other.sv
//               ^ punctuation.accessor.dot.sv
//                ^^^ variable.other.sv
//                    ^^^^^^ keyword.control.before.sv
//                           ^^^ variable.other.sv
//                              ^ punctuation.accessor.dot.sv
//                               ^^^ variable.other.sv
    }

    // foreach in constraint with braces
    rand int arr[10];
    constraint c7 {
        foreach (arr[i]) {
//      ^^^^^^^ keyword.control.foreach.sv
//               ^^^ variable.other.sv
            arr[i] > 0;
        }
    }

    // unique constraint
    constraint c8 {
        unique {a, b, c};
//      ^^^^^^ keyword.other.unique.sv
    }

    // disable soft
    constraint c9 {
        disable soft a;
//      ^^^^^^^ keyword.control.disable.sv
//              ^^^^ keyword.other.soft.sv
//                   ^ variable.other.sv
    }

    // implication with braces
    constraint c10 {
        (a > 0) -> {
//              ^^ keyword.operator.constraint.sv
//                 ^ punctuation.section.braces.begin.sv
            b == 1;
            c == 2;
        };
//      ^ punctuation.section.braces.end.sv
    }

    // soft with dist
    rand int mode;
    constraint c11 {
        soft mode dist { 0 := 10, 1 := 20, 2 := 30 };
//      ^^^^ keyword.other.soft.sv
//           ^^^^ variable.other.sv
//                ^^^^ keyword.other.dist.sv
    }

    // soft with inside
    constraint c12 {
        soft mode inside { 0, 1, 2, 3 };
//      ^^^^ keyword.other.soft.sv
//           ^^^^ variable.other.sv
//                ^^^^^^ keyword.other.inside.sv
    }
endclass
//<-------- storage.type.class.sv

// Inline constraint block followed by more of the expression
module inline_constraint_then_more;
  initial begin
    if (pkt.randomize() with { len < 4; } == 1)
//                                        ^^ keyword.operator.comparison.sv
//                                            ^ punctuation.section.group.end.sv
      ok = 1;
//    ^^ variable.other.sv
    void'(pkt.randomize() with {
      len < 4;
    }
    );
//  ^ punctuation.section.group.end.sv
    ok = 2;
//  ^^ variable.other.sv
  end
endmodule

// A constraint header whose parenthesis or brace starts on a later line keeps
// it, and ends where it closes
class header_paren_on_next_line;
  rand int a, b, arr[4];
  constraint c {
    if
//  ^^ keyword.control.if.sv
      (a > 0) b == 1;
//    ^ punctuation.section.group.begin.sv
//          ^ punctuation.section.group.end.sv
    foreach
//  ^^^^^^^ keyword.control.foreach.sv
      (arr[i]) arr[i] < 4;
//    ^ punctuation.section.group.begin.sv
//           ^ punctuation.section.group.end.sv
    unique
//  ^^^^^^ keyword.other.unique.sv
      {a, b};
//    ^ punctuation.section.braces.begin.sv
//         ^ punctuation.section.braces.end.sv
    a dist
//    ^^^^ keyword.other.dist.sv
      {0 := 1, 1 := 2};
//    ^ punctuation.section.braces.begin.sv
//                   ^ punctuation.section.braces.end.sv
  }
//^ punctuation.section.braces.end.sv
endclass

// A prototype whose qualifiers lead to "constraint" is a constraint prototype,
// also with "static" after "extern" (A.1.10); one whose qualifiers lead to
// "function" or "task", "pure virtual" included, is a method prototype (A.1.9).
// A qualifier after "virtual" is a qualifier, never the name of an interface.
class extern_static_constraints;
  extern static constraint c1;
//^^^^^^ storage.modifier.extern.sv
//              ^^^^^^^^^^ meta.class-constraint.sv storage.type.constraint.sv
//                         ^^ variable.other.sv
  extern pure virtual function void p();
//       ^^^^ storage.modifier.pure.sv
  extern static function void f();
//^^^^^^ storage.modifier.extern.sv - meta.class-constraint.sv
//                            ^ entity.name.function.sv
  extern static task t();
//                   ^ entity.name.function.sv
  virtual protected function void d(); endfunction
//        ^^^^^^^^^ storage.modifier.protected.sv
  int x;
//    ^ variable.other.sv
endclass

// A constraint item ends at its ";" or at the "}" of its block, also where its
// name or its end is on a later line or after a comment
class constraint_items_across_lines;
  extern static constraint
    c1;
//  ^^ variable.other.sv
  int a1;
//^^^ storage.type.built-in.sv
  constraint c2 /* later */;
//                         ^ punctuation.terminator.semicolon.sv
  int a2;
//^^^ storage.type.built-in.sv
  pure constraint
    c3;
//  ^^ variable.other.sv
  static constraint c4
  {
    x > 0;
  }
//^ punctuation.section.braces.end.sv
  int a3;
//^^^ storage.type.built-in.sv
  constraint c5 // a comment that ends in }
  {
    x dist // weights {}
      {1 := 2};
//       ^^ keyword.operator.dist.sv
  }
  constraint c6 { x dist /* weights */ {1 := 2}; }
//                                        ^^ keyword.operator.dist.sv
  int a4;
//^^^ meta.class-body.sv storage.type.built-in.sv
endclass

// In a file that holds only class items and in a macro, a constraint is still
// a constraint, also after "extern" or "static", and an extern method keeps its
// qualifiers. So does a constraint in a package and an extern method in an
// interface
extern static constraint c5;
//            ^^^^^^^^^^ storage.type.constraint.sv
//                       ^^ variable.other.sv
`define DECLARE_C6 extern constraint c6;
//                        ^^^^^^^^^^ storage.type.constraint.sv
static constraint k::c7 { x > 0; }
//<------ storage.modifier.static.sv
//     ^^^^^^^^^^ meta.class-constraint.sv storage.type.constraint.sv
extern static function void f2();
//     ^^^^^^ storage.modifier.static.sv
extern function new(int a);
//              ^^^ entity.name.function.sv
`define DECLARE_T2 extern protected task t2();
//                        ^^^^^^^^^ storage.modifier.protected.sv
package constraint_in_package;
  static constraint k::c8 { x > 0; }
//^^^^^^ storage.modifier.static.sv
//       ^^^^^^^^^^ meta.class-constraint.sv storage.type.constraint.sv
endpackage
interface extern_methods_in_interface;
  extern static function void f3();
//       ^^^^^^ storage.modifier.static.sv
  extern forkjoin task t3();
//       ^^^^^^^^ storage.modifier.forkjoin.sv
  int x3;
//    ^^ variable.other.sv
endinterface

// After "with", the names a constraint block may refer to are in parentheses,
// and an array method's "with" takes the parenthesis alone (A.8.2)
module inline_constraint_with_names;
  initial begin
    ok = c.randomize() with (x) { x > 0; };
//                              ^ meta.constraint-block.sv punctuation.section.braces.begin.sv
//                                       ^ punctuation.section.braces.end.sv
//                                        ^ punctuation.terminator.semicolon.sv
    n = q.find with (item > 3);
//                            ^ punctuation.terminator.semicolon.sv
    m = q.sum with (item) / 2;
//                        ^ keyword.operator.arithmetic.sv
    ok = c.randomize() with (x) /* names */ { x > 0; };
//                                          ^ meta.constraint-block.sv punctuation.section.braces.begin.sv
    y = {q.sum with (item)}; z = 1;
//                         ^ - meta.concatenation.sv
//                           ^ variable.other.sv - meta.concatenation.sv
    ok = c.randomize() with (x)
      { x > 0; };
//    ^ meta.constraint-block.sv punctuation.section.braces.begin.sv
  end
//^^^ keyword.control.end.sv
endmodule

class array_method_in_constraint;
  constraint k { s inside {a.find with (item > 1)}; }
  int after;
//    ^^^^^ variable.other.sv - meta.constraint-block.sv
endclass

// A randsequence header whose parenthesis starts on a later line
module randsequence_paren_on_next_line;
  initial begin
    randsequence
//  ^^^^^^^^^^^^ keyword.control.randsequence.sv
      (main)
//    ^ punctuation.section.group.begin.sv
//         ^ punctuation.section.group.end.sv
      main : if
//           ^^ keyword.control.if.sv
        (a) x else y;
//      ^ meta.rs-if-else.sv punctuation.section.group.begin.sv
//        ^ meta.rs-if-else.sv punctuation.section.group.end.sv
//            ^^^^ keyword.control.else.sv
      x : repeat
//        ^^^^^^ keyword.control.repeat.sv
        (2) y;
//      ^ meta.rs-repeat.sv punctuation.section.group.begin.sv
//        ^ meta.rs-repeat.sv punctuation.section.group.end.sv
//          ^ variable.other.sv - meta.rs-repeat.sv
      y : case
//        ^^^^ keyword.control.case.sv
        (a)
//      ^ punctuation.section.group.begin.sv
//        ^ punctuation.section.group.end.sv
        default : z;
//      ^^^^^^^ keyword.control.default.sv
      endcase;
//    ^^^^^^^ keyword.control.endcase.sv
      z : { ok = 1; };
//    ^ variable.other.sv
//             ^ keyword.operator.assignment.sv
    endsequence
//  ^^^^^^^^^^^ keyword.control.endsequence.sv
    ok = 2;
//     ^ keyword.operator.assignment.sv
  end
endmodule
