// SYNTAX TEST "source-text.sv"

// The genvar keyword has one scope, in a genvar declaration (LRM A.2.1.3) and in
// the genvar_initialization of a loop generate construct (LRM A.4.2)
module m;
  genvar i;
//^^^^^^ meta.genvar-declaration.sv storage.modifier.genvar.sv
//       ^ variable.other.sv
  for (genvar j = 0; j < 4; j++) begin : g
//     ^^^^^^ storage.modifier.genvar.sv
//            ^ variable.other.sv
  end
  generate
    for (genvar k = 0; k < 4; k++) begin : h
//       ^^^^^^ meta.generate-region.sv storage.modifier.genvar.sv
//              ^ variable.other.sv
    end
  endgenerate
  for (i = 0; i < 4; i++) begin : l
//     ^ variable.other.sv
  end
endmodule

interface ifc;
  for (genvar j = 0; j < 4; j++) begin : g
//     ^^^^^^ storage.modifier.genvar.sv
  end
endinterface

program p;
  for (genvar j = 0; j < 4; j++) begin : g
//     ^^^^^^ storage.modifier.genvar.sv
  end
endprogram

checker c;
  for (genvar j = 0; j < 4; j++) begin : g
//     ^^^^^^ storage.modifier.genvar.sv
  end
endchecker

// A generate construct whose parenthesis starts on a later line keeps its
// parenthesis, and ends at the parenthesis that closes it
module generate_paren_on_next_line;
  for
//^^^ keyword.control.for.sv
    (genvar i = 0; i < 4; i++) begin : g
//  ^ meta.for.sv punctuation.section.group.begin.sv
//   ^^^^^^ meta.for.sv storage.modifier.genvar.sv
//                           ^ meta.for.sv punctuation.section.group.end.sv
  end
  if
//^^ keyword.control.if.sv
    (P) begin : h
//  ^ punctuation.section.group.begin.sv - meta.parenthesis.sv
//    ^ punctuation.section.group.end.sv - meta.parenthesis.sv
  end
  case
//^^^^ keyword.control.case.sv
    (P)
//  ^ punctuation.section.group.begin.sv - meta.parenthesis.sv
//    ^ punctuation.section.group.end.sv - meta.parenthesis.sv
    0 : begin : k
//    ^ punctuation.separator.colon.sv
//      ^^^^^ keyword.control.begin.sv
    end
  endcase
//^^^^^^^ keyword.control.endcase.sv
  assign x = 1;
//^^^^^^ keyword.control.assign.sv
endmodule

// An item of a case generate construct is a module item, whether or not it is
// a begin-end block (27.5)
module case_generate_items;
  case (W)
    0: sub u0 (.a(d));
//     ^^^ entity.name.type.sv
//         ^^ variable.other.sv
//             ^ punctuation.definition.named-port-connection.sv
//              ^ variable.parameter.sv
    1, 2: sub #(.N(2)) u1 (.a(d));
//            ^ punctuation.definition.parameter-assignment-or-delay.sv - meta.delay.sv
//               ^ variable.parameter.sv
//                     ^^ variable.other.sv
    3: assign y = 1;
//     ^^^^^^ keyword.control.assign.sv - meta.procedural-continuous-assignment.sv
    4: begin : g
//     ^^^^^ keyword.control.begin.sv
      sub u2 (.a(d));
//        ^^ variable.other.sv
    end
    5: if (P) sub u3 (.a(d));
//                ^^ variable.other.sv
    else sub u4 (.a(d));
//  ^^^^ keyword.control.else.sv
//           ^^ variable.other.sv
    6: case (P) 0: sub u5 (.a(d)); endcase
//                     ^^ variable.other.sv
//                                 ^^^^^^^ keyword.control.endcase.sv
    7: wire w;
//     ^^^^ entity.name.type.sv
    default sub u6 (.a(d));
//  ^^^^^^^ keyword.control.default.sv
//              ^^ variable.other.sv
  endcase
  sub u7 (.a(d));
//    ^^ variable.other.sv
endmodule

// The same holds in a generate region, in a generate block, in an interface,
// in a program and in a checker
module case_generate_positions;
  generate
    case (W) 0: sub u0 (.a(d)); endcase
//                  ^^ variable.other.sv
  endgenerate
  if (P) begin : g
    case (W) 0: sub u1 (.a(d)); endcase
//                  ^^ variable.other.sv
  end
endmodule

interface case_generate_in_interface;
  case (W) 0: sub u0 (.a(d)); endcase
//                ^^ variable.other.sv
endinterface

program case_generate_in_program;
  case (W) 0: assign y = 1; endcase
//            ^^^^^^ keyword.control.assign.sv - meta.procedural-continuous-assignment.sv
endprogram

checker case_generate_in_checker;
  case (W) 0: assign y = 1; endcase
//            ^^^^^^ keyword.control.assign.sv - meta.procedural-continuous-assignment.sv
endchecker

// A variable of a parameterized type looks like an instance up to its name. In
// a generate block it is read as at module level.
module parameterized_type_in_generate;
  if (P) begin
    c #(4) v = 1;
//           ^ keyword.operator.assignment.sv
//             ^ constant.numeric.integer.sv
  end
  case (P)
    0: c #(4) w = 1;
//              ^ keyword.operator.assignment.sv
//                ^ constant.numeric.integer.sv
  endcase
endmodule

// A case or an if that is the statement of initial, always or final reads its
// items as statements, also where it starts on a later line
module procedural_case_and_if;
  always @(s)
    unique case (s)
//  ^^^^^^ keyword.control.unique.sv
      IDLE, BUSY: y = 0;
//    ^^^^ variable.other.constant.sv
//          ^^^^ variable.other.constant.sv
//                ^ variable.other.sv
      DONE: y = 2;
//    ^^^^ variable.other.constant.sv - variable.other.block.sv
      default y = 1;
//            ^ variable.other.sv
    endcase
  initial casez (s) 2'b1?: y = 0; endcase
//                         ^ variable.other.sv
  initial case (s) inside [0:3]: y = 0; endcase
//                 ^^^^^^ keyword.control.inside.sv
//                               ^ variable.other.sv
  always @(posedge c)
    if (r) q <= 0;
//         ^ variable.other.sv
    else q <= d;
//  ^^^^ keyword.control.else.sv
//         ^^ keyword.operator.assignment.sv
  initial case (v) matches tagged A &&& c: y = 0; endcase
//                                  ^^^ keyword.operator.andandand.sv
//                                         ^ variable.other.sv
  final case (s) 0: $display(s); endcase
//                  ^^^^^^^^ meta.system-tf-call.sv
  initial case (s) 0, IDLE: blk: begin y = 0; end endcase
//                          ^^^ variable.other.block.sv
endmodule

// A label after the label of an item names the generate block or the
// assertion that follows it
module labels_after_item_labels;
  case (W)
    0: g0: begin sub u0 (.a(d)); end
//     ^^ variable.other.block.sv
    1: a1: assert property (p);
//     ^^ variable.other.block.sv
    default: g1: begin end
//           ^^ variable.other.block.sv
  endcase
endmodule

// "default clocking" and "default disable iff" are items of a case generate
// construct. The "default" is read as the label, since only the token after it
// tells the two apart, and the item after it is still read.
module default_items_in_case_generate;
  case (W)
    0: default clocking cb @(posedge c); endclocking
//     ^^^^^^^ keyword.control.default.sv
//             ^^^^^^^^ storage.type.clocking.sv
//                         ^^^^^^^^^^^^^ meta.clocking-declaration.sv
//                                       ^^^^^^^^^^^ storage.type.clocking.sv
    1: default disable iff (r);
//             ^^^^^^^^^^^^^^^^ meta.default-disable.sv
    2: sub u1 (.a(d));
//         ^^ variable.other.sv
  endcase
endmodule

// A keyword before "#(" starts a delay, not the type of an instance
module keywords_before_a_delay;
  assign #(1) y = a;
//^^^^^^ keyword.control.assign.sv
  and #(1) g0 (o, a, b);
//^^^ - meta.data-declaration-or-module-instantiation.sv
  if (P) begin
    assign #(1) z = a;
//  ^^^^^^ keyword.control.assign.sv
    and #(1) g1 (o, a, b);
//  ^^^ - meta.data-declaration-or-module-instantiation.sv
  end
  case (W)
    0: assign #(1) z = a;
//     ^^^^^^ keyword.control.assign.sv
  endcase
endmodule
