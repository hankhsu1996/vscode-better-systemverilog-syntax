// SYNTAX TEST "source-text.sv"

// A parenthesis in an expression is a parenthesized expression. The arguments
// of a let expression start only after the let's name, and the range list of
// inside only in its braces.
module parenthesis;
  localparam int p = (w + 1) * 2;
//                   ^ meta.parenthesis.sv punctuation.section.group.begin.sv
  initial x = (w + 1) * 2;
//            ^ meta.parenthesis.sv punctuation.section.group.begin.sv
  let l(a) = a + 1;
  initial x = l(w) + pkg::l(w);
//            ^ entity.name.function.sv
//             ^ meta.tf-call.sv punctuation.section.group.begin.sv
//                   ^^^ entity.name.namespace.sv
//                        ^ entity.name.function.sv
//                         ^ meta.tf-call.sv punctuation.section.group.begin.sv
  initial if (type(a) == type(b)) x = 1;
//            ^^^^ meta.type-reference.sv keyword.other.type.sv
//                       ^^^^ meta.type-reference.sv keyword.other.type.sv
  initial if (y inside {a, [b:c]}) x = 1;
//                     ^ punctuation.section.braces.begin.sv - meta.concatenation.sv
//                      ^ variable.other.sv
//                                 ^ variable.other.sv
endmodule

// The operands of a constant expression are constants (11.2.1), so a name in
// a constant expression is a constant however deep it stands
module constant_names #(parameter int a = w + f(w) + {w, pkg::c}) (input int i = (w));
//                                        ^ variable.other.constant.sv
//                                              ^ variable.other.constant.sv
//                                                    ^ variable.other.constant.sv
//                                                            ^ variable.other.constant.sv
//                                                                                ^ variable.other.constant.sv
  localparam int q = (w + 1) + f(w) + {w, w} + pkg::c;
//                    ^ variable.other.constant.sv
//                               ^ variable.other.constant.sv
//                                     ^ variable.other.constant.sv
//                                        ^ variable.other.constant.sv
//                                                  ^ variable.other.constant.sv
  typedef enum {A = w, B = f(w)} e_t;
//                  ^ variable.other.constant.sv
//                           ^ variable.other.constant.sv
  (* weight = f(w) *) logic z;
//              ^ variable.other.constant.sv
  covergroup g;
    type_option.weight = f(w);
//                         ^ variable.other.constant.sv
  endgroup
  initial x = {<< w {y}};
//                ^ variable.other.constant.sv
//                   ^ - variable.other.constant.sv
endmodule

// A name outside a constant expression is read as any name, and a string or a
// comment in a constant expression holds no name
module not_constant;
  localparam string s = {"w", w /* w */};
//                        ^ string.quoted.double.sv - variable.other.constant.sv
//                              ^^^^^^^ comment.block.sv - variable.other.constant.sv
  assign y = (w) + f(w);
//            ^ variable.other.sv
//                   ^ variable.other.sv
  initial x = w;
//            ^ variable.other.sv
endmodule

// A key of an assignment pattern, a member after a dot and the name of an
// attribute stand in a constant expression without being operands, so each
// reads as it does anywhere else
module labels;
  localparam s_t r = '{a: w, b: 2, N: 3};
//                     ^ variable.other.sv
//                        ^ variable.other.constant.sv
//                           ^ variable.other.sv
//                                 ^ variable.other.constant.sv
  localparam int t = s.b + s.c + (*x, y, z = 1*) d;
//                     ^ variable.other.sv
//                                 ^ entity.other.attribute-name.sv
//                                    ^ entity.other.attribute-name.sv
//                                       ^ entity.other.attribute-name.sv
//                                         ^ keyword.operator.assignment.sv
//                                               ^ variable.other.constant.sv
endmodule
