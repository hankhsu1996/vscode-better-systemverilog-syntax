// SYNTAX TEST "source-text.sv"

// Parameter/localparam with keyword-containing expressions
// NOTE: LRM formal syntax (Annex A) does not include inside_expression or
// tagged_union_expression in constant_expression. However, most tools accept
// these in parameter contexts.

// Tagged union type for testing
typedef union tagged {
    void Unset;
    int Value;
} tagged_int;

module test_param_expressions;

    // tagged_union_expression: tagged member_identifier [ primary ]
    localparam tagged_int p1 = tagged Unset;
//  ^^^^^^^^^^ storage.modifier.localparam.sv
//             ^^^^^^^^^^ entity.name.type.sv
//                        ^^ variable.other.constant.sv
//                           ^ keyword.operator.assignment.sv
//                             ^^^^^^ keyword.other.tagged.sv
//                                    ^^^^^ variable.other.enummember.sv

    localparam tagged_int p2 = tagged Value(42);
//  ^^^^^^^^^^ storage.modifier.localparam.sv
//                        ^^ variable.other.constant.sv
//                             ^^^^^^ keyword.other.tagged.sv
//                                    ^^^^^ variable.other.enummember.sv
//                                         ^ punctuation.section.group.begin.sv
//                                          ^^ constant.numeric.integer.sv
//                                            ^ punctuation.section.group.end.sv

    // inside_expression: expression inside { range_list }
    localparam int val = 5;

    // inside WITHOUT parentheses
    localparam int in_range = val inside {1, 2, 3, 4, 5};
//  ^^^^^^^^^^ storage.modifier.localparam.sv
//                 ^^^^^^^^ variable.other.constant.sv
//                            ^^^ variable.other.constant.sv
//                                ^^^^^^ keyword.other.inside.sv

    // parameter with tagged expression
    parameter tagged_int q1 = tagged Unset;
//  ^^^^^^^^^ storage.modifier.parameter.sv
//                       ^^ variable.other.constant.sv
//                            ^^^^^^ keyword.other.tagged.sv
//                                   ^^^^^ variable.other.enummember.sv

    parameter tagged_int q2 = tagged Value(100);
//  ^^^^^^^^^ storage.modifier.parameter.sv
//                            ^^^^^^ keyword.other.tagged.sv
//                                   ^^^^^ variable.other.enummember.sv

endmodule

// A user type is told from a variable by the name after it, also where packed
// dimensions stand between the two
module packed_user_types (
  input word [3:0] a,
//      ^^^^ entity.name.type.sv
//                 ^ variable.other.sv
  output pkg::word [3:0] b
//            ^^^^ entity.name.type.sv
);
  word [3:0] c;
//^^^^ entity.name.type.sv
//           ^ variable.other.sv
  word [1:0][3:0] d;
//^^^^ entity.name.type.sv
//                ^ variable.other.sv
  word [W[0]-1:0] e;
//^^^^ entity.name.type.sv
//                ^ variable.other.sv
  localparam word [3:0] P = 0;
//           ^^^^ entity.name.type.sv
//                      ^ variable.other.constant.sv
  function void f(input word [3:0] g);
//                      ^^^^ entity.name.type.sv
//                                 ^ variable.other.sv
    word [3:0] h;
//  ^^^^ entity.name.type.sv
//             ^ variable.other.sv
  endfunction
  initial begin
    word [3:0] i;
//  ^^^^ entity.name.type.sv
//             ^ variable.other.sv
    i[3:0] = c[1];
//  ^ variable.other.sv
//           ^ variable.other.sv
    @(posedge c[0] or e) d[1] = i[2];
//            ^ variable.other.sv
//                    ^ variable.other.sv
//                       ^ variable.other.sv
//                              ^ variable.other.sv
  end
endmodule

// A type the language provides is the type of something, and a type the user
// declared is a name
module built_in_types (
  input wire [3:0] a,
//      ^^^^ storage.type.built-in.sv
  input interconnect b,
//      ^^^^^^^^^^^^ storage.type.built-in.sv
  output logic y
//       ^^^^^ storage.type.built-in.sv
);
  bit [1:0] flags;
//^^^ storage.type.built-in.sv
  int count;
//^^^ storage.type.built-in.sv
  real ratio;
//^^^^ storage.type.built-in.sv
  string name;
//^^^^^^ storage.type.built-in.sv
  chandle handle;
//^^^^^^^ storage.type.built-in.sv
  event done;
//^^^^^ storage.type.built-in.sv
  my_t cfg;
//^^^^ entity.name.type.sv
  tri bus;
//^^^ storage.type.built-in.sv
  wire (strong0, weak1) pulled = 1'b0;
//^^^^ storage.type.built-in.sv
//      ^^^^^^^ storage.modifier.strong0.sv
//                      ^^^^^^ variable.other.sv
  interconnect link;
//^^^^^^^^^^^^ storage.type.built-in.sv
  typedef union tagged { void Invalid; int Valid; } maybe_t;
//                       ^^^^ storage.type.built-in.sv
//                                     ^^^ storage.type.built-in.sv
  function void report(int code);
//         ^^^^ storage.type.built-in.sv
//                     ^^^ storage.type.built-in.sv
    void'(check(code));
//  ^^^^ storage.type.built-in.sv
    $display(string'(code));
//           ^^^^^^ storage.type.built-in.sv
  endfunction
//^^^^^^^^^^^ storage.type.function.sv
endmodule
