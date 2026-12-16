// SYNTAX TEST "source-text.sv"

// A comment between two tokens only separates them (5.4), so each construct
// below reads as it does without the comment, and the code after it is
// outside it

// assert property
module m_assert_property;
  assert /* c */ property (p_a) else $error;
//^^^^^^ keyword.control.assert.sv
//       ^^^^^^^ comment.block.sv
//               ^^^^^^^^ keyword.control.property.sv
//                        ^ punctuation.section.group.begin.sv
//                         ^^^ variable.other.sv
//                            ^ punctuation.section.group.end.sv
//                              ^^^^ keyword.control.else.sv
//                                   ^^^^^^ entity.name.function.sv
//                                         ^ punctuation.terminator.semicolon.sv
  logic after_assert_property;
//      ^^^^^^^^^^^^^^^^^^^^^ variable.other.sv - meta.property-declaration-body.sv
endmodule
//<--------- storage.type.module.sv
// assert final
module m_assert_final;
  initial begin
    assert /* c */ final (x) else $error;
//  ^^^^^^ keyword.control.assert.sv
//         ^^^^^^^ comment.block.sv
//                 ^^^^^ keyword.control.final.sv
//                       ^ punctuation.section.group.begin.sv
//                        ^ variable.other.sv
//                         ^ punctuation.section.group.end.sv
//                           ^^^^ keyword.control.else.sv
//                                ^^^^^^ entity.name.function.sv
//                                      ^ punctuation.terminator.semicolon.sv
    after_assert_final = 1;
//  ^^^^^^^^^^^^^^^^^^ variable.other.sv
  end
endmodule
//<--------- storage.type.module.sv
// default clocking reference
module m_default_clocking;
  default /* c */ clocking cb_a;
//^^^^^^^ keyword.other.default.sv
//        ^^^^^^^ comment.block.sv
//                ^^^^^^^^ storage.type.clocking.sv
//                         ^^^^ variable.other.sv
//                             ^ punctuation.terminator.semicolon.sv
  logic after_default_clocking;
//      ^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv - meta.clocking-declaration.sv
endmodule
//<--------- storage.type.module.sv
// default disable
module m_default_disable;
  default /* c */ disable iff (rst);
//^^^^^^^ keyword.other.default.sv
//        ^^^^^^^ comment.block.sv
//                ^^^^^^^ keyword.control.disable.sv
//                        ^^^ keyword.control.iff.sv
//                            ^ punctuation.section.group.begin.sv
//                             ^^^ variable.other.sv
//                                ^ punctuation.section.group.end.sv
//                                 ^ punctuation.terminator.semicolon.sv
  logic after_default_disable;
//      ^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// property disable iff
module m_property_disable_iff;
  assert property (@(posedge clk) disable /* c */ iff (rst) a);
//^^^^^^ keyword.control.assert.sv
//       ^^^^^^^^ keyword.control.property.sv
//                ^ punctuation.section.group.begin.sv
//                 ^ punctuation.definition.event.sv
//                  ^ punctuation.section.group.begin.sv
//                   ^^^^^^^ keyword.other.posedge.sv
//                           ^^^ variable.other.sv
//                              ^ punctuation.section.group.end.sv
//                                ^^^^^^^ keyword.control.disable.sv
//                                        ^^^^^^^ comment.block.sv
//                                                ^^^ keyword.control.iff.sv
//                                                    ^ punctuation.section.group.begin.sv
//                                                     ^^^ variable.other.sv
//                                                        ^ punctuation.section.group.end.sv
//                                                          ^ variable.other.sv
//                                                           ^ punctuation.section.group.end.sv
//                                                            ^ punctuation.terminator.semicolon.sv
  logic after_property_disable_iff;
//      ^^^^^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// extern module
extern /* c */ module m_extern_module (input a);
//<------ storage.modifier.extern.sv
//     ^^^^^^^ comment.block.sv
//             ^^^^^^ storage.type.module.sv
//                    ^^^^^^^^^^^^^^^ entity.name.type.sv
//                                    ^ punctuation.section.group.begin.sv
//                                     ^^^^^ storage.modifier.input.sv
//                                           ^ variable.other.sv
//                                            ^ punctuation.section.group.end.sv
//                                             ^ punctuation.terminator.semicolon.sv
module m_after_extern_module;
//       ^^^^^^^^^^^^^^^^^^^ entity.name.type.sv
  logic after_extern_module;
//      ^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// extern static constraint
class c_extern_static_constraint;
  extern /* c */ static constraint c1;
//^^^^^^ storage.modifier.extern.sv
//       ^^^^^^^ comment.block.sv
//               ^^^^^^ storage.modifier.static.sv
//                      ^^^^^^^^^^ storage.type.constraint.sv
//                                 ^^ variable.other.sv
//                                   ^ punctuation.terminator.semicolon.sv
  int after_extern_static_constraint;
//    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endclass
//<-------- storage.type.class.sv
// pure virtual
virtual class c_pure_virtual;
  pure /* c */ virtual function void f();
//^^^^ storage.modifier.pure.sv
//     ^^^^^^^ comment.block.sv
//             ^^^^^^^ storage.modifier.virtual.sv
//                     ^^^^^^^^ storage.type.function.sv
//                              ^^^^ storage.type.built-in.sv
//                                   ^ entity.name.function.sv
//                                    ^ punctuation.section.group.begin.sv
//                                     ^ punctuation.section.group.end.sv
//                                      ^ punctuation.terminator.semicolon.sv
  int after_pure_virtual;
//    ^^^^^^^^^^^^^^^^^^ variable.other.sv - meta.function-declaration.sv meta.function-declaration-body.sv
endclass
//<-------- storage.type.class.sv
// interface class
interface /* c */ class ic_a;
//<--------- storage.type.interface.sv
//        ^^^^^^^ comment.block.sv
//                ^^^^^ storage.type.class.sv
//                      ^^^^ entity.name.type.sv
//                          ^ punctuation.terminator.semicolon.sv
endclass
module m_after_interface_class;
//       ^^^^^^^^^^^^^^^^^^^^^ entity.name.type.sv - meta.interface-body.sv variable.other.sv
  logic after_interface_class;
//      ^^^^^^^^^^^^^^^^^^^^^ variable.other.sv - meta.interface-body.sv
endmodule
//<--------- storage.type.module.sv - meta.interface-body.sv
// virtual interface
module m_virtual_interface;
  virtual /* c */ interface bus_if vif;
//^^^^^^^ storage.modifier.virtual.sv
//        ^^^^^^^ comment.block.sv
//                ^^^^^^^^^ storage.type.interface.sv
//                          ^^^^^^ entity.name.type.sv
//                                 ^^^ variable.other.sv
//                                    ^ punctuation.terminator.semicolon.sv
  logic after_virtual_interface;
//      ^^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv - meta.interface-body.sv
endmodule
//<--------- storage.type.module.sv - meta.module-body.sv meta.interface-body.sv
// wait fork
module m_wait_fork;
  initial begin
    wait /* c */ fork;
//  ^^^^ keyword.control.wait.sv
//       ^^^^^^^ comment.block.sv
//               ^^^^ keyword.control.fork.sv
//                   ^ punctuation.terminator.semicolon.sv
    after_wait_fork = 1;
//  ^^^^^^^^^^^^^^^ variable.other.sv - meta.par-block.sv
  end
endmodule
//<--------- storage.type.module.sv
// disable fork
module m_disable_fork;
  initial begin
    disable /* c */ fork;
//  ^^^^^^^ keyword.control.disable.sv
//          ^^^^^^^ comment.block.sv
//                  ^^^^ keyword.control.fork.sv
//                      ^ punctuation.terminator.semicolon.sv
    after_disable_fork = 1;
//  ^^^^^^^^^^^^^^^^^^ variable.other.sv - meta.par-block.sv
  end
endmodule
//<--------- storage.type.module.sv
// parameter type
module m_parameter_type #(parameter /* c */ type T = int);
//<------ storage.type.module.sv
//     ^^^^^^^^^^^^^^^^ entity.name.type.sv
//                      ^ punctuation.definition.parameter-port-list.sv
//                       ^ punctuation.section.group.begin.sv
//                        ^^^^^^^^^ storage.modifier.parameter.sv
//                                  ^^^^^^^ comment.block.sv
//                                          ^^^^ storage.type.type.sv
//                                               ^ entity.name.type.sv
//                                                 ^ keyword.operator.assignment.sv
//                                                   ^^^ storage.type.built-in.sv
//                                                      ^ punctuation.section.group.end.sv
//                                                       ^ punctuation.terminator.semicolon.sv
  logic after_parameter_type;
//      ^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// dpi import
module m_dpi_import;
  import /* c */ "DPI-C" function void c_f(int a);
//^^^^^^ keyword.control.import.sv
//       ^^^^^^^ comment.block.sv
//               ^^^^^^^ string.quoted.double.sv
//                       ^^^^^^^^ storage.type.function.sv
//                                ^^^^ storage.type.built-in.sv
//                                     ^^^ entity.name.function.sv
//                                        ^ punctuation.section.group.begin.sv
//                                         ^^^ storage.type.built-in.sv
//                                             ^ variable.other.sv
//                                              ^ punctuation.section.group.end.sv
//                                               ^ punctuation.terminator.semicolon.sv
  logic after_dpi_import;
//      ^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// covergroup sample
module m_covergroup_sample;
  covergroup cg_sample with /* c */ function sample(int v);
//^^^^^^^^^^ storage.type.covergroup.sv
//           ^^^^^^^^^ entity.name.type.sv
//                     ^^^^ keyword.other.with.sv
//                          ^^^^^^^ comment.block.sv
//                                  ^^^^^^^^ storage.type.function.sv
//                                           ^^^^^^ entity.name.function.sv
//                                                 ^ punctuation.section.group.begin.sv
//                                                  ^^^ storage.type.built-in.sv
//                                                      ^ variable.other.sv
//                                                       ^ punctuation.section.group.end.sv
//                                                        ^ punctuation.terminator.semicolon.sv
  endgroup
  logic after_covergroup_sample;
//      ^^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// wildcard bins
module m_wildcard_bins;
  covergroup cg_wildcard @(e);
    coverpoint v {
      wildcard /* c */ bins b = {4'b1???};
//    ^^^^^^^^ storage.modifier.wildcard.sv
//             ^^^^^^^ comment.block.sv
//                     ^^^^ storage.type.bins.sv
//                          ^ variable.other.sv
//                            ^ keyword.operator.assignment.sv
//                              ^ punctuation.section.braces.begin.sv
//                               ^^^^^^^ constant.numeric.binary.sv
//                                      ^ punctuation.section.braces.end.sv
//                                       ^ punctuation.terminator.semicolon.sv
    }
  endgroup
  logic after_wildcard_bins;
//      ^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// rand join
module m_rand_join;
  initial begin
    randsequence (main)
      main : rand /* c */ join a b;
//    ^^^^ variable.other.sv
//         ^ punctuation.separator.colon.sv
//           ^^^^ keyword.control.rand.sv
//                ^^^^^^^ comment.block.sv
//                        ^^^^ keyword.control.join.sv
//                             ^ variable.other.sv
//                               ^ variable.other.sv
//                                ^ punctuation.terminator.semicolon.sv
      a : { x = 1; };
      b : { x = 2; };
    endsequence
    after_rand_join = 1;
//  ^^^^^^^^^^^^^^^ variable.other.sv
  end
endmodule
//<--------- storage.type.module.sv
// anonymous program
package p_anonymous_program;
  program /* c */ ;
//^^^^^^^ storage.type.program.sv
//        ^^^^^^^ comment.block.sv
//                ^ punctuation.terminator.semicolon.sv
    function void f();
    endfunction
  endprogram
  int after_anonymous_program;
//    ^^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endpackage
//<---------- storage.type.package.sv
// module name
module /* c */ m_module_name;
//<------ storage.type.module.sv
//     ^^^^^^^ comment.block.sv
//             ^^^^^^^^^^^^^ entity.name.type.sv
//                          ^ punctuation.terminator.semicolon.sv
  logic after_module_name;
//      ^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// delay
module m_delay;
  initial begin
    # /* c */ (5) x = 1;
//  ^ punctuation.definition.delay.sv
//    ^^^^^^^ comment.block.sv
//            ^ punctuation.section.group.begin.sv
//             ^ constant.numeric.integer.sv
//              ^ punctuation.section.group.end.sv
//                ^ variable.other.sv
//                  ^ keyword.operator.assignment.sv
//                    ^ constant.numeric.integer.sv
//                     ^ punctuation.terminator.semicolon.sv
    after_delay = 1;
//  ^^^^^^^^^^^ variable.other.sv
  end
endmodule
//<--------- storage.type.module.sv
// named port
module m_named_port;
  sub u_sub (.a /* c */ (x));
//^^^ entity.name.type.sv
//    ^^^^^ variable.other.sv
//          ^ punctuation.section.group.begin.sv
//           ^ punctuation.definition.named-port-connection.sv
//            ^ variable.parameter.sv
//              ^^^^^^^ comment.block.sv
//                      ^ punctuation.section.group.begin.sv
//                       ^ variable.other.sv
//                        ^^ punctuation.section.group.end.sv
//                          ^ punctuation.terminator.semicolon.sv
  logic after_named_port;
//      ^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// sized number
module m_sized_number;
  initial begin
    x = 8 /* c */ 'hFF;
//  ^ variable.other.sv
//    ^ keyword.operator.assignment.sv
//      ^ constant.numeric.integer.sv
//        ^^^^^^^ comment.block.sv
//                ^^^^ constant.numeric.hex.sv
//                    ^ punctuation.terminator.semicolon.sv
    after_sized_number = 1;
//  ^^^^^^^^^^^^^^^^^^ variable.other.sv
  end
endmodule
//<--------- storage.type.module.sv
// a line comment and a line break
module m_line_comment;
  assert // c
//^^^^^^ keyword.control.assert.sv
//       ^^^^ comment.line.sv
    property (p_a);
//  ^^^^^^^^ keyword.control.property.sv
  default clocking cb_line // c
    ;
//  ^ punctuation.terminator.semicolon.sv
  logic after_line_comment;
//      ^^^^^^^^^^^^^^^^^^ variable.other.sv - meta.property-declaration-body.sv meta.clocking-declaration.sv
endmodule
//<--------- storage.type.module.sv
class c_line_comment;
  extern // c
    static constraint c1;
//  ^^^^^^ storage.modifier.static.sv
//         ^^^^^^^^^^ storage.type.constraint.sv
  int after_line_comment;
//    ^^^^^^^^^^^^^^^^^^ variable.other.sv
endclass
//<-------- storage.type.class.sv
