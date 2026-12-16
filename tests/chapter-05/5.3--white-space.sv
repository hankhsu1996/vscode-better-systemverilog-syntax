// SYNTAX TEST "source-text.sv"

// A line break between two tokens only separates them (5.3), so each construct
// below reads as it does on one line, and the code after it is outside it

// assert property
module m_assert_property;
  assert
//^^^^^^ keyword.control.assert.sv
    property (p_a) else $error;
//  ^^^^^^^^ keyword.control.property.sv
//           ^ punctuation.section.group.begin.sv
//            ^^^ variable.other.sv
//               ^ punctuation.section.group.end.sv
//                 ^^^^ keyword.control.else.sv
//                      ^^^^^^ entity.name.function.sv
//                            ^ punctuation.terminator.semicolon.sv
  logic after_assert_property;
//      ^^^^^^^^^^^^^^^^^^^^^ variable.other.sv - meta.property-declaration-body.sv
endmodule
//<--------- storage.type.module.sv
// assume property
module m_assume_property;
  assume
//^^^^^^ keyword.control.assume.sv
    property (p_a);
//  ^^^^^^^^ keyword.control.property.sv
//           ^ punctuation.section.group.begin.sv
//            ^^^ variable.other.sv
//               ^ punctuation.section.group.end.sv
//                ^ punctuation.terminator.semicolon.sv
  logic after_assume_property;
//      ^^^^^^^^^^^^^^^^^^^^^ variable.other.sv - meta.property-declaration-body.sv
endmodule
//<--------- storage.type.module.sv
// cover property
module m_cover_property;
  cover
//^^^^^ keyword.control.cover.sv
    property (p_a);
//  ^^^^^^^^ keyword.control.property.sv
//           ^ punctuation.section.group.begin.sv
//            ^^^ variable.other.sv
//               ^ punctuation.section.group.end.sv
//                ^ punctuation.terminator.semicolon.sv
  logic after_cover_property;
//      ^^^^^^^^^^^^^^^^^^^^ variable.other.sv - meta.property-declaration-body.sv
endmodule
//<--------- storage.type.module.sv
// cover sequence
module m_cover_sequence;
  cover
//^^^^^ keyword.control.cover.sv
    sequence (s_a);
//  ^^^^^^^^ keyword.control.sequence.sv
//           ^ punctuation.section.group.begin.sv
//            ^^^ variable.other.sv
//               ^ punctuation.section.group.end.sv
//                ^ punctuation.terminator.semicolon.sv
  logic after_cover_sequence;
//      ^^^^^^^^^^^^^^^^^^^^ variable.other.sv - meta.sequence-declaration-body.sv
endmodule
//<--------- storage.type.module.sv
// restrict property
module m_restrict_property;
  restrict
//^^^^^^^^ keyword.control.restrict.sv
    property (p_a);
//  ^^^^^^^^ keyword.control.property.sv
//           ^ punctuation.section.group.begin.sv
//            ^^^ variable.other.sv
//               ^ punctuation.section.group.end.sv
//                ^ punctuation.terminator.semicolon.sv
  logic after_restrict_property;
//      ^^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv - meta.property-declaration-body.sv
endmodule
//<--------- storage.type.module.sv
// procedural assert property
module m_procedural_assert;
  always @(posedge clk) begin
    assert
//  ^^^^^^ keyword.control.assert.sv
      property (p_a);
//    ^^^^^^^^ keyword.control.property.sv
//             ^ punctuation.section.group.begin.sv
//              ^^^ variable.other.sv
//                 ^ punctuation.section.group.end.sv
//                  ^ punctuation.terminator.semicolon.sv
    after_procedural_assert = 1;
//  ^^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv - meta.property-declaration-body.sv
  end
endmodule
//<--------- storage.type.module.sv
// assert final
module m_assert_final;
  initial begin
    assert
//  ^^^^^^ keyword.control.assert.sv
      final (x) else $error;
//    ^^^^^ keyword.control.final.sv
//          ^ punctuation.section.group.begin.sv
//           ^ variable.other.sv
//            ^ punctuation.section.group.end.sv
//              ^^^^ keyword.control.else.sv
//                   ^^^^^^ entity.name.function.sv
//                         ^ punctuation.terminator.semicolon.sv
    after_assert_final = 1;
//  ^^^^^^^^^^^^^^^^^^ variable.other.sv
  end
endmodule
//<--------- storage.type.module.sv
// assume #0
module m_assume_zero;
  initial begin
    assume
//  ^^^^^^ keyword.control.assume.sv
      #0 (x);
//    ^ punctuation.definition.delay.sv
//     ^ constant.numeric.integer.sv
//       ^ punctuation.section.group.begin.sv
//        ^ variable.other.sv
//         ^ punctuation.section.group.end.sv
//          ^ punctuation.terminator.semicolon.sv
    after_assume_zero = 1;
//  ^^^^^^^^^^^^^^^^^ variable.other.sv
  end
endmodule
//<--------- storage.type.module.sv
// cover #0
module m_cover_zero;
  initial begin
    cover
//  ^^^^^ keyword.control.cover.sv
      #0 (x);
//    ^ punctuation.definition.delay.sv
//     ^ constant.numeric.integer.sv
//       ^ punctuation.section.group.begin.sv
//        ^ variable.other.sv
//         ^ punctuation.section.group.end.sv
//          ^ punctuation.terminator.semicolon.sv
    after_cover_zero = 1;
//  ^^^^^^^^^^^^^^^^ variable.other.sv
  end
endmodule
//<--------- storage.type.module.sv
// assert group
module m_assert_group;
  initial begin
    assert
//  ^^^^^^ keyword.control.assert.sv
      (x) else $error;
//    ^ punctuation.section.group.begin.sv
//     ^ variable.other.sv
//      ^ punctuation.section.group.end.sv
//        ^^^^ keyword.control.else.sv
//             ^^^^^^ entity.name.function.sv
//                   ^ punctuation.terminator.semicolon.sv
    after_assert_group = 1;
//  ^^^^^^^^^^^^^^^^^^ variable.other.sv
  end
endmodule
//<--------- storage.type.module.sv
// expect
module m_expect;
  initial begin
    expect
//  ^^^^^^ keyword.control.expect.sv
      (p_a);
//    ^ punctuation.section.group.begin.sv
//     ^^^ variable.other.sv
//        ^ punctuation.section.group.end.sv
//         ^ punctuation.terminator.semicolon.sv
    after_expect = 1;
//  ^^^^^^^^^^^^ variable.other.sv
  end
endmodule
//<--------- storage.type.module.sv
// default clocking reference
module m_default_clocking;
  default
//^^^^^^^ keyword.other.default.sv
    clocking cb_a;
//  ^^^^^^^^ storage.type.clocking.sv
//           ^^^^ variable.other.sv
//               ^ punctuation.terminator.semicolon.sv
  logic after_default_clocking;
//      ^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv - meta.clocking-declaration.sv
endmodule
//<--------- storage.type.module.sv
// default clocking semicolon
module m_default_clocking_semicolon;
  default clocking cb_b
//^^^^^^^ keyword.other.default.sv
//        ^^^^^^^^ storage.type.clocking.sv
//                 ^^^^ variable.other.sv
    ;
//  ^ punctuation.terminator.semicolon.sv
  logic after_default_clocking_semicolon;
//      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv - meta.clocking-declaration.sv
endmodule
//<--------- storage.type.module.sv
// default clocking name
module m_default_clocking_name;
  default clocking
//^^^^^^^ keyword.other.default.sv
//        ^^^^^^^^ storage.type.clocking.sv
    cb_c;
//  ^^^^ variable.other.sv
//      ^ punctuation.terminator.semicolon.sv
  logic after_default_clocking_name;
//      ^^^^^^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv - meta.clocking-declaration.sv
endmodule
//<--------- storage.type.module.sv
// default clocking block
module m_default_clocking_block;
  default
//^^^^^^^ keyword.other.default.sv
    clocking cb_d @(posedge clk);
//  ^^^^^^^^ storage.type.clocking.sv
//           ^^^^ variable.other.sv
//                ^ punctuation.definition.event.sv
//                 ^ punctuation.section.group.begin.sv
//                  ^^^^^^^ keyword.other.posedge.sv
//                          ^^^ variable.other.sv
//                             ^ punctuation.section.group.end.sv
//                              ^ punctuation.terminator.semicolon.sv
    input a;
  endclocking
  logic after_default_clocking_block;
//      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// global clocking
module m_global_clocking;
  global
//^^^^^^ storage.modifier.global.sv
    clocking gc @(posedge clk);
//  ^^^^^^^^ storage.type.clocking.sv
//           ^^ variable.other.sv
//              ^ punctuation.definition.event.sv
//               ^ punctuation.section.group.begin.sv
//                ^^^^^^^ keyword.other.posedge.sv
//                        ^^^ variable.other.sv
//                           ^ punctuation.section.group.end.sv
//                            ^ punctuation.terminator.semicolon.sv
  endclocking
  logic after_global_clocking;
//      ^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// clocking event
module m_clocking_event;
  clocking cb_e
//^^^^^^^^ storage.type.clocking.sv
//         ^^^^ variable.other.sv
    @(posedge clk);
//  ^ punctuation.definition.event.sv
//   ^ punctuation.section.group.begin.sv
//    ^^^^^^^ keyword.other.posedge.sv
//            ^^^ variable.other.sv
//               ^ punctuation.section.group.end.sv
//                ^ punctuation.terminator.semicolon.sv
    input a;
  endclocking
  logic after_clocking_event;
//      ^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// default disable
module m_default_disable;
  default
//^^^^^^^ keyword.other.default.sv
    disable iff (rst);
//  ^^^^^^^ keyword.control.disable.sv
//          ^^^ keyword.control.iff.sv
//              ^ punctuation.section.group.begin.sv
//               ^^^ variable.other.sv
//                  ^ punctuation.section.group.end.sv
//                   ^ punctuation.terminator.semicolon.sv
  logic after_default_disable;
//      ^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// default disable iff
module m_default_disable_iff;
  default disable
//^^^^^^^ keyword.other.default.sv
//        ^^^^^^^ keyword.control.disable.sv
    iff (rst);
//  ^^^ keyword.control.iff.sv
//      ^ punctuation.section.group.begin.sv
//       ^^^ variable.other.sv
//          ^ punctuation.section.group.end.sv
//           ^ punctuation.terminator.semicolon.sv
  logic after_default_disable_iff;
//      ^^^^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// property disable iff
module m_property_disable_iff;
  assert property (@(posedge clk) disable
//^^^^^^ keyword.control.assert.sv
//       ^^^^^^^^ keyword.control.property.sv
//                ^ punctuation.section.group.begin.sv
//                 ^ punctuation.definition.event.sv
//                  ^ punctuation.section.group.begin.sv
//                   ^^^^^^^ keyword.other.posedge.sv
//                           ^^^ variable.other.sv
//                              ^ punctuation.section.group.end.sv
//                                ^^^^^^^ keyword.control.disable.sv
    iff (rst) a);
//  ^^^ keyword.control.iff.sv
//      ^ punctuation.section.group.begin.sv
//       ^^^ variable.other.sv
//          ^ punctuation.section.group.end.sv
//            ^ variable.other.sv
//             ^ punctuation.section.group.end.sv
//              ^ punctuation.terminator.semicolon.sv
  logic after_property_disable_iff;
//      ^^^^^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// sequence disable iff
module m_sequence_disable_iff;
  cover sequence (@(posedge clk) disable
//^^^^^ keyword.control.cover.sv
//      ^^^^^^^^ keyword.control.sequence.sv
//               ^ punctuation.section.group.begin.sv
//                ^ punctuation.definition.event.sv
//                 ^ punctuation.section.group.begin.sv
//                  ^^^^^^^ keyword.other.posedge.sv
//                          ^^^ variable.other.sv
//                             ^ punctuation.section.group.end.sv
//                               ^^^^^^^ keyword.control.disable.sv
    iff (rst) a);
//  ^^^ keyword.control.iff.sv
//      ^ punctuation.section.group.begin.sv
//       ^^^ variable.other.sv
//          ^ punctuation.section.group.end.sv
//            ^ variable.other.sv
//             ^ punctuation.section.group.end.sv
//              ^ punctuation.terminator.semicolon.sv
  logic after_sequence_disable_iff;
//      ^^^^^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// nexttime
module m_nexttime;
  property p_nexttime;
    nexttime
//  ^^^^^^^^ keyword.other.nexttime.sv
      [2] a;
//    ^ punctuation.section.brackets.begin.sv
//     ^ constant.numeric.integer.sv
//      ^ punctuation.section.brackets.end.sv
//        ^ variable.other.sv
//         ^ punctuation.terminator.semicolon.sv
  endproperty
  logic after_nexttime;
//      ^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// s_eventually
module m_s_eventually;
  property p_s_eventually;
    s_eventually
//  ^^^^^^^^^^^^ keyword.other.s_eventually.sv
      [1:2] a;
//    ^ punctuation.section.brackets.begin.sv
//     ^ constant.numeric.integer.sv
//      ^ punctuation.separator.colon.sv
//       ^ constant.numeric.integer.sv
//        ^ punctuation.section.brackets.end.sv
//          ^ variable.other.sv
//           ^ punctuation.terminator.semicolon.sv
  endproperty
  logic after_s_eventually;
//      ^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// extern module
extern
//<------ storage.modifier.extern.sv
  module m_extern_module (input a);
//^^^^^^ storage.type.module.sv
//       ^^^^^^^^^^^^^^^ entity.name.type.sv
//                       ^ punctuation.section.group.begin.sv
//                        ^^^^^ storage.modifier.input.sv
//                              ^ variable.other.sv
//                               ^ punctuation.section.group.end.sv
//                                ^ punctuation.terminator.semicolon.sv
module m_after_extern_module;
//       ^^^^^^^^^^^^^^^^^^^ entity.name.type.sv
  logic after_extern_module;
//      ^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// extern module name
extern module
//<------ storage.modifier.extern.sv
//     ^^^^^^ storage.type.module.sv
  m_extern_module_name (input a);
//^^^^^^^^^^^^^^^^^^^^ entity.name.type.sv
//                     ^ punctuation.section.group.begin.sv
//                      ^^^^^ storage.modifier.input.sv
//                            ^ variable.other.sv
//                             ^ punctuation.section.group.end.sv
//                              ^ punctuation.terminator.semicolon.sv
module m_after_extern_module_name;
//       ^^^^^^^^^^^^^^^^^^^^^^^^ entity.name.type.sv
  logic after_extern_module_name;
//      ^^^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// extern interface in module
module m_extern_interface;
  extern
//^^^^^^ storage.modifier.extern.sv
    interface i_extern (input a);
//  ^^^^^^^^^ storage.type.interface.sv
//            ^^^^^^^^ entity.name.type.sv
//                     ^ punctuation.section.group.begin.sv
//                      ^^^^^ storage.modifier.input.sv
//                            ^ variable.other.sv
//                             ^ punctuation.section.group.end.sv
//                              ^ punctuation.terminator.semicolon.sv
  logic after_extern_interface;
//      ^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv - meta.interface-body.sv
endmodule
//<--------- storage.type.module.sv - meta.module-body.sv meta.interface-body.sv
// extern function
class c_extern_function;
  extern
//^^^^^^ storage.modifier.extern.sv
    function void f(int a);
//  ^^^^^^^^ storage.type.function.sv
//           ^^^^ storage.type.built-in.sv
//                ^ entity.name.function.sv
//                 ^ punctuation.section.group.begin.sv
//                  ^^^ storage.type.built-in.sv
//                      ^ variable.other.sv
//                       ^ punctuation.section.group.end.sv
//                        ^ punctuation.terminator.semicolon.sv
  int after_extern_function;
//    ^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endclass
//<-------- storage.type.class.sv
// extern static constraint
class c_extern_static_constraint;
  extern
//^^^^^^ storage.modifier.extern.sv
    static constraint c1;
//  ^^^^^^ storage.modifier.static.sv
//         ^^^^^^^^^^ storage.type.constraint.sv
//                    ^^ variable.other.sv
//                      ^ punctuation.terminator.semicolon.sv
  int after_extern_static_constraint;
//    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endclass
//<-------- storage.type.class.sv
// extern static then constraint
class c_extern_constraint;
  extern static
//^^^^^^ storage.modifier.extern.sv
//       ^^^^^^ storage.modifier.static.sv
    constraint c2;
//  ^^^^^^^^^^ storage.type.constraint.sv
//             ^^ variable.other.sv
//               ^ punctuation.terminator.semicolon.sv
  int after_extern_constraint;
//    ^^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endclass
//<-------- storage.type.class.sv
// extern forkjoin
interface i_extern_forkjoin;
  extern
//^^^^^^ storage.modifier.extern.sv
    forkjoin task t();
//  ^^^^^^^^ storage.modifier.forkjoin.sv
//           ^^^^ storage.type.task.sv
//                ^ entity.name.function.sv
//                 ^ punctuation.section.group.begin.sv
//                  ^ punctuation.section.group.end.sv
//                   ^ punctuation.terminator.semicolon.sv
  logic after_extern_forkjoin;
//      ^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endinterface
//<------------ storage.type.interface.sv
// pure virtual
virtual class c_pure_virtual;
  pure
//^^^^ storage.modifier.pure.sv
    virtual function void f();
//  ^^^^^^^ storage.modifier.virtual.sv
//          ^^^^^^^^ storage.type.function.sv
//                   ^^^^ storage.type.built-in.sv
//                        ^ entity.name.function.sv
//                         ^ punctuation.section.group.begin.sv
//                          ^ punctuation.section.group.end.sv
//                           ^ punctuation.terminator.semicolon.sv
  int after_pure_virtual;
//    ^^^^^^^^^^^^^^^^^^ variable.other.sv - meta.function-declaration.sv meta.function-declaration-body.sv
endclass
//<-------- storage.type.class.sv
// pure virtual function
virtual class c_pure_virtual_function;
  pure virtual
//^^^^ storage.modifier.pure.sv
//     ^^^^^^^ storage.modifier.virtual.sv
    function void g();
//  ^^^^^^^^ storage.type.function.sv
//           ^^^^ storage.type.built-in.sv
//                ^ entity.name.function.sv
//                 ^ punctuation.section.group.begin.sv
//                  ^ punctuation.section.group.end.sv
//                   ^ punctuation.terminator.semicolon.sv
  int after_pure_virtual_function;
//    ^^^^^^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endclass
//<-------- storage.type.class.sv
// pure constraint
virtual class c_pure_constraint;
  pure
//^^^^ storage.modifier.pure.sv
    constraint c3;
//  ^^^^^^^^^^ storage.type.constraint.sv
//             ^^ variable.other.sv
//               ^ punctuation.terminator.semicolon.sv
  int after_pure_constraint;
//    ^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endclass
//<-------- storage.type.class.sv
// interface class method
interface class ic_method;
  pure
//^^^^ storage.modifier.pure.sv
    virtual function void h();
//  ^^^^^^^ storage.modifier.virtual.sv
//          ^^^^^^^^ storage.type.function.sv
//                   ^^^^ storage.type.built-in.sv
//                        ^ entity.name.function.sv
//                         ^ punctuation.section.group.begin.sv
//                          ^ punctuation.section.group.end.sv
//                           ^ punctuation.terminator.semicolon.sv
endclass
module m_after_interface_class_method;
//       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ entity.name.type.sv
  logic after_interface_class_method;
//      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// interface class
interface
//<--------- storage.type.interface.sv
  class ic_a;
//^^^^^ storage.type.class.sv
//      ^^^^ entity.name.type.sv
//          ^ punctuation.terminator.semicolon.sv
endclass
module m_after_interface_class;
//       ^^^^^^^^^^^^^^^^^^^^^ entity.name.type.sv - meta.interface-body.sv variable.other.sv
  logic after_interface_class;
//      ^^^^^^^^^^^^^^^^^^^^^ variable.other.sv - meta.interface-body.sv
endmodule
//<--------- storage.type.module.sv - meta.interface-body.sv
// virtual interface
module m_virtual_interface;
  virtual
//^^^^^^^ storage.modifier.virtual.sv
    interface bus_if vif;
//  ^^^^^^^^^ storage.type.interface.sv
//            ^^^^^^ entity.name.type.sv
//                   ^^^ variable.other.sv
//                      ^ punctuation.terminator.semicolon.sv
  logic after_virtual_interface;
//      ^^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv - meta.interface-body.sv
endmodule
//<--------- storage.type.module.sv - meta.module-body.sv meta.interface-body.sv
// virtual interface name
module m_virtual_interface_name;
  virtual interface
//^^^^^^^ storage.modifier.virtual.sv
//        ^^^^^^^^^ storage.type.interface.sv
    bus_if vif;
//  ^^^^^^ entity.name.type.sv
//         ^^^ variable.other.sv
//            ^ punctuation.terminator.semicolon.sv
  logic after_virtual_interface_name;
//      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv - meta.interface-body.sv
endmodule
//<--------- storage.type.module.sv - meta.module-body.sv meta.interface-body.sv
// virtual function
class c_virtual_function;
  virtual
//^^^^^^^ storage.modifier.virtual.sv
    function void f();
//  ^^^^^^^^ storage.type.function.sv
//           ^^^^ storage.type.built-in.sv
//                ^ entity.name.function.sv
//                 ^ punctuation.section.group.begin.sv
//                  ^ punctuation.section.group.end.sv
//                   ^ meta.function-declaration.sv
  endfunction
  int after_virtual_function;
//    ^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endclass
//<-------- storage.type.class.sv
// virtual class
virtual
//<------- storage.modifier.virtual.sv
  class c_virtual_class;
//^^^^^ storage.type.class.sv
//      ^^^^^^^^^^^^^^^ entity.name.type.sv
//                     ^ punctuation.terminator.semicolon.sv
  int after_virtual_class;
//    ^^^^^^^^^^^^^^^^^^^ variable.other.sv
endclass
//<-------- storage.type.class.sv
// wait fork
module m_wait_fork;
  initial begin
    wait
//  ^^^^ keyword.control.wait.sv
      fork;
//    ^^^^ keyword.control.fork.sv
//        ^ punctuation.terminator.semicolon.sv
    after_wait_fork = 1;
//  ^^^^^^^^^^^^^^^ variable.other.sv - meta.par-block.sv
  end
endmodule
//<--------- storage.type.module.sv
// wait group
module m_wait_group;
  initial begin
    wait
//  ^^^^ keyword.control.wait.sv
      (x);
//    ^ punctuation.section.group.begin.sv
//     ^ variable.other.sv
//      ^ punctuation.section.group.end.sv
//       ^ punctuation.terminator.semicolon.sv
    after_wait_group = 1;
//  ^^^^^^^^^^^^^^^^ variable.other.sv
  end
endmodule
//<--------- storage.type.module.sv
// disable fork
module m_disable_fork;
  initial begin
    disable
//  ^^^^^^^ keyword.control.disable.sv
      fork;
//    ^^^^ keyword.control.fork.sv
//        ^ punctuation.terminator.semicolon.sv
    after_disable_fork = 1;
//  ^^^^^^^^^^^^^^^^^^ variable.other.sv - meta.par-block.sv
  end
endmodule
//<--------- storage.type.module.sv
// disable block
module m_disable_block;
  initial begin
    disable
//  ^^^^^^^ keyword.control.disable.sv
      blk;
//    ^^^ variable.other.sv
//       ^ punctuation.terminator.semicolon.sv
    after_disable_block = 1;
//  ^^^^^^^^^^^^^^^^^^^ variable.other.sv
  end
endmodule
//<--------- storage.type.module.sv
// disable soft
class c_disable_soft;
  constraint c4 {
    disable
//  ^^^^^^^ keyword.control.disable.sv
      soft x;
//    ^^^^ keyword.other.soft.sv
//         ^ variable.other.sv
//          ^ punctuation.terminator.semicolon.sv
  }
  int after_disable_soft;
//    ^^^^^^^^^^^^^^^^^^ variable.other.sv
endclass
//<-------- storage.type.class.sv
// parameter type
module m_parameter_type #(parameter
//<------ storage.type.module.sv
//     ^^^^^^^^^^^^^^^^ entity.name.type.sv
//                      ^ punctuation.definition.parameter-port-list.sv
//                       ^ punctuation.section.group.begin.sv
//                        ^^^^^^^^^ storage.modifier.parameter.sv
  type T = int);
//^^^^ storage.type.type.sv
//     ^ entity.name.type.sv
//       ^ keyword.operator.assignment.sv
//         ^^^ storage.type.built-in.sv
//            ^ punctuation.section.group.end.sv
//             ^ punctuation.terminator.semicolon.sv
  logic after_parameter_type;
//      ^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// localparam type
module m_localparam_type;
  localparam
//^^^^^^^^^^ storage.modifier.localparam.sv
    type T = int;
//  ^^^^ storage.type.type.sv
//       ^ entity.name.type.sv
//         ^ keyword.operator.assignment.sv
//           ^^^ storage.type.built-in.sv
//              ^ punctuation.terminator.semicolon.sv
  logic after_localparam_type;
//      ^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// dpi import
module m_dpi_import;
  import
//^^^^^^ keyword.control.import.sv
    "DPI-C" function void c_f(int a);
//  ^^^^^^^ string.quoted.double.sv
//          ^^^^^^^^ storage.type.function.sv
//                   ^^^^ storage.type.built-in.sv
//                        ^^^ entity.name.function.sv
//                           ^ punctuation.section.group.begin.sv
//                            ^^^ storage.type.built-in.sv
//                                ^ variable.other.sv
//                                 ^ punctuation.section.group.end.sv
//                                  ^ punctuation.terminator.semicolon.sv
  logic after_dpi_import;
//      ^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// dpi export
module m_dpi_export;
  export
//^^^^^^ keyword.control.export.sv
    "DPI-C" function e_f;
//  ^^^^^^^ string.quoted.double.sv
//          ^^^^^^^^ storage.type.function.sv
//                   ^^^ entity.name.function.sv
//                      ^ punctuation.terminator.semicolon.sv
  logic after_dpi_export;
//      ^^^^^^^^^^^^^^^^ variable.other.sv - meta.function-declaration.sv meta.function-declaration-body.sv
endmodule
//<--------- storage.type.module.sv
// covergroup sample
module m_covergroup_sample;
  covergroup cg_sample with
//^^^^^^^^^^ storage.type.covergroup.sv
//           ^^^^^^^^^ entity.name.type.sv
//                     ^^^^ keyword.other.with.sv
    function sample(int v);
//  ^^^^^^^^ storage.type.function.sv
//           ^^^^^^ entity.name.function.sv
//                 ^ punctuation.section.group.begin.sv
//                  ^^^ storage.type.built-in.sv
//                      ^ variable.other.sv
//                       ^ punctuation.section.group.end.sv
//                        ^ punctuation.terminator.semicolon.sv
  endgroup
  logic after_covergroup_sample;
//      ^^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// wildcard bins
module m_wildcard_bins;
  covergroup cg_wildcard @(e);
    coverpoint v {
      wildcard
//    ^^^^^^^^ storage.modifier.wildcard.sv
        bins b = {4'b1???};
//      ^^^^ storage.type.bins.sv
//           ^ variable.other.sv
//             ^ keyword.operator.assignment.sv
//               ^ punctuation.section.braces.begin.sv
//                ^^^^^^^ constant.numeric.binary.sv
//                       ^ punctuation.section.braces.end.sv
//                        ^ punctuation.terminator.semicolon.sv
    }
  endgroup
  logic after_wildcard_bins;
//      ^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// default sequence
module m_default_sequence;
  covergroup cg_default @(e);
    coverpoint v {
      bins b = default
//    ^^^^ storage.type.bins.sv
//         ^ variable.other.sv
//           ^ keyword.operator.assignment.sv
//             ^^^^^^^ keyword.other.default.sv
        sequence;
//      ^^^^^^^^ keyword.other.sequence.sv
//              ^ punctuation.terminator.semicolon.sv
    }
  endgroup
  logic after_default_sequence;
//      ^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// rand join
module m_rand_join;
  initial begin
    randsequence (main)
      main : rand
//    ^^^^ variable.other.sv
//         ^ punctuation.separator.colon.sv
//           ^^^^ keyword.control.rand.sv
        join a b;
//      ^^^^ keyword.control.join.sv
//           ^ variable.other.sv
//             ^ variable.other.sv
//              ^ punctuation.terminator.semicolon.sv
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
  program
//^^^^^^^ storage.type.program.sv
    ;
//  ^ punctuation.terminator.semicolon.sv
    function void f();
    endfunction
  endprogram
  int after_anonymous_program;
//    ^^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endpackage
//<---------- storage.type.package.sv
// function new
class c_function_new;
  function
//^^^^^^^^ storage.type.function.sv
    new();
//  ^^^ entity.name.function.sv
//     ^ punctuation.section.group.begin.sv
//      ^ punctuation.section.group.end.sv
//       ^ meta.function-declaration.sv
  endfunction
  int after_function_new;
//    ^^^^^^^^^^^^^^^^^^ variable.other.sv
endclass
//<-------- storage.type.class.sv
// super new
class c_super_new extends c_base;
  function new();
    super
//  ^^^^^ variable.language.super.sv
      .new();
//    ^ punctuation.accessor.dot.sv
//     ^^^ entity.name.function.sv
//        ^ punctuation.section.group.begin.sv
//         ^ punctuation.section.group.end.sv
//          ^ punctuation.terminator.semicolon.sv
    after_super_new = 1;
//  ^^^^^^^^^^^^^^^ variable.other.sv
  endfunction
endclass
//<-------- storage.type.class.sv
// option
module m_option;
  covergroup cg_option @(e);
    option
//  ^^^^^^ variable.language.option.sv
      .per_instance = 1;
//    ^ punctuation.accessor.dot.sv
//     ^^^^^^^^^^^^ variable.other.sv
//                  ^ keyword.operator.assignment.sv
//                    ^ constant.numeric.integer.sv
//                     ^ punctuation.terminator.semicolon.sv
  endgroup
  logic after_option;
//      ^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// union tagged
module m_union_tagged;
  typedef union
//^^^^^^^ keyword.control.typedef.sv
//        ^^^^^ storage.type.union.sv
    tagged { int a; } u_t;
//  ^^^^^^ storage.modifier.tagged.sv
//         ^ punctuation.section.braces.begin.sv
//           ^^^ storage.type.built-in.sv
//               ^ variable.other.constant.sv
//                ^ punctuation.terminator.semicolon.sv
//                  ^ punctuation.section.braces.end.sv
//                    ^^^ entity.name.type.sv
//                       ^ punctuation.terminator.semicolon.sv
  logic after_union_tagged;
//      ^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// module name
module
//<------ storage.type.module.sv
  m_module_name;
//^^^^^^^^^^^^^ entity.name.type.sv
//             ^ punctuation.terminator.semicolon.sv
  logic after_module_name;
//      ^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// module parameters
module m_module_parameters
//<------ storage.type.module.sv
//     ^^^^^^^^^^^^^^^^^^^ entity.name.type.sv
  #(parameter W = 1) (input a);
//^ punctuation.definition.parameter-port-list.sv
// ^ punctuation.section.group.begin.sv
//  ^^^^^^^^^ storage.modifier.parameter.sv
//            ^ variable.other.constant.sv
//              ^ keyword.operator.assignment.sv
//                ^ constant.numeric.integer.sv
//                 ^ punctuation.section.group.end.sv
//                   ^ punctuation.section.group.begin.sv
//                    ^^^^^ storage.modifier.input.sv
//                          ^ variable.other.sv
//                           ^ punctuation.section.group.end.sv
//                            ^ punctuation.terminator.semicolon.sv
  logic after_module_parameters;
//      ^^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// module lifetime
module
//<------ storage.type.module.sv
  static m_module_lifetime;
//^^^^^^ storage.modifier.static.sv
//       ^^^^^^^^^^^^^^^^^ entity.name.type.sv
//                        ^ punctuation.terminator.semicolon.sv
  logic after_module_lifetime;
//      ^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// package name
package
//<------- storage.type.package.sv
  p_package_name;
//^^^^^^^^^^^^^^ entity.name.namespace.sv
//              ^ punctuation.terminator.semicolon.sv
  int after_package_name;
//    ^^^^^^^^^^^^^^^^^^ variable.other.sv
endpackage
//<---------- storage.type.package.sv
// class name
class
//<----- storage.type.class.sv
  c_class_name;
//^^^^^^^^^^^^ entity.name.type.sv
//            ^ punctuation.terminator.semicolon.sv
  int after_class_name;
//    ^^^^^^^^^^^^^^^^ variable.other.sv
endclass
//<-------- storage.type.class.sv
// interface name
interface
//<--------- storage.type.interface.sv
  i_interface_name;
//^^^^^^^^^^^^^^^^ entity.name.type.sv
//                ^ punctuation.terminator.semicolon.sv
  logic after_interface_name;
//      ^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endinterface
//<------------ storage.type.interface.sv
// program name
program
//<------- storage.type.program.sv
  p_program_name;
//^^^^^^^^^^^^^^ entity.name.type.sv
//              ^ punctuation.terminator.semicolon.sv
  logic after_program_name;
//      ^^^^^^^^^^^^^^^^^^ variable.other.sv
endprogram
//<---------- storage.type.program.sv
// checker name
checker
//<------- storage.type.checker.sv
  ck_checker_name;
//^^^^^^^^^^^^^^^ entity.name.type.sv
//               ^ punctuation.terminator.semicolon.sv
  logic after_checker_name;
//      ^^^^^^^^^^^^^^^^^^ variable.other.sv
endchecker
//<---------- storage.type.checker.sv
// property name
module m_property_name;
  property
//^^^^^^^^ storage.type.property.sv
    p_name;
//  ^^^^^^ entity.name.type.sv
//        ^ punctuation.terminator.semicolon.sv
    a;
  endproperty
  logic after_property_name;
//      ^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// sequence name
module m_sequence_name;
  sequence
//^^^^^^^^ storage.type.sequence.sv
    s_name;
//  ^^^^^^ entity.name.type.sv
//        ^ punctuation.terminator.semicolon.sv
    a;
  endsequence
  logic after_sequence_name;
//      ^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// covergroup name
module m_covergroup_name;
  covergroup
//^^^^^^^^^^ storage.type.covergroup.sv
    cg_name;
//  ^^^^^^^ entity.name.type.sv
//         ^ punctuation.terminator.semicolon.sv
  endgroup
  logic after_covergroup_name;
//      ^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// let name
module m_let_name;
  let
//^^^ storage.type.let.sv
    l_name = 1;
//  ^^^^^^ entity.name.function.sv
//         ^ keyword.operator.assignment.sv
//           ^ constant.numeric.integer.sv
//            ^ punctuation.terminator.semicolon.sv
  logic after_let_name;
//      ^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// begin label
module m_begin_label;
  initial begin :
//^^^^^^^ keyword.control.initial.sv
//        ^^^^^ keyword.control.begin.sv
//              ^ punctuation.separator.colon.sv
    lbl
//  ^^^ variable.other.block.sv
    after_begin_label = 1;
//  ^^^^^^^^^^^^^^^^^ variable.other.sv
  end
endmodule
//<--------- storage.type.module.sv
// delay
module m_delay;
  initial begin
    #
//  ^ punctuation.definition.delay.sv
      (5) x = 1;
//    ^ punctuation.section.group.begin.sv
//     ^ constant.numeric.integer.sv
//      ^ punctuation.section.group.end.sv
//        ^ variable.other.sv
//          ^ keyword.operator.assignment.sv
//            ^ constant.numeric.integer.sv
//             ^ punctuation.terminator.semicolon.sv
    after_delay = 1;
//  ^^^^^^^^^^^ variable.other.sv
  end
endmodule
//<--------- storage.type.module.sv
// event control
module m_event_control;
  always @
//^^^^^^ keyword.control.always.sv
//       ^ punctuation.definition.event.sv
    (posedge clk) x <= 1;
//  ^ punctuation.section.group.begin.sv
//   ^^^^^^^ keyword.other.posedge.sv
//           ^^^ variable.other.sv
//              ^ punctuation.section.group.end.sv
//                ^ variable.other.sv
//                  ^^ keyword.operator.assignment.sv
//                     ^ constant.numeric.integer.sv
//                      ^ punctuation.terminator.semicolon.sv
  logic after_event_control;
//      ^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// named port
module m_named_port;
  sub u_sub (.a
//^^^ entity.name.type.sv
//    ^^^^^ variable.other.sv
//          ^ punctuation.section.group.begin.sv
//           ^ punctuation.definition.named-port-connection.sv
//            ^ variable.parameter.sv
    (x));
//  ^ punctuation.section.group.begin.sv
//   ^ variable.other.sv
//    ^^ punctuation.section.group.end.sv
//      ^ punctuation.terminator.semicolon.sv
  logic after_named_port;
//      ^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// drive strength
module m_drive_strength;
  wire (
//^^^^ storage.type.built-in.sv
//     ^ punctuation.section.group.begin.sv
    strong0, weak1) w = 1;
//  ^^^^^^^ storage.modifier.strong0.sv
//         ^ punctuation.separator.comma.sv
//           ^^^^^ storage.modifier.weak1.sv
//                ^ punctuation.section.group.end.sv
//                  ^ variable.other.sv
//                    ^ keyword.operator.assignment.sv
//                      ^ constant.numeric.integer.sv
//                       ^ punctuation.terminator.semicolon.sv
  logic after_drive_strength;
//      ^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// charge strength
module m_charge_strength;
  trireg (
//^^^^^^ storage.type.built-in.sv
//       ^ punctuation.section.group.begin.sv
    small) t;
//  ^^^^^ storage.modifier.small.sv
//       ^ punctuation.section.group.end.sv
//         ^ variable.other.sv
//          ^ punctuation.terminator.semicolon.sv
  logic after_charge_strength;
//      ^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// sized number
module m_sized_number;
  initial begin
    x = 8'h
//  ^ variable.other.sv
//    ^ keyword.operator.assignment.sv
//      ^^^ constant.numeric.hex.sv
      FF;
//    ^^ constant.numeric.hex.sv
//      ^ punctuation.terminator.semicolon.sv
    after_sized_number = 1;
//  ^^^^^^^^^^^^^^^^^^ variable.other.sv
  end
endmodule
//<--------- storage.type.module.sv
// cycle delay range
module m_cycle_delay_range;
  sequence s_cycle;
    a ##
//  ^ variable.other.sv
//    ^^ keyword.operator.cycle-delay.sv
      [1:2] b;
//    ^ punctuation.section.brackets.begin.sv
//     ^ constant.numeric.integer.sv
//      ^ punctuation.separator.colon.sv
//       ^ constant.numeric.integer.sv
//        ^ punctuation.section.brackets.end.sv
//          ^ variable.other.sv
//           ^ punctuation.terminator.semicolon.sv
  endsequence
  logic after_cycle_delay_range;
//      ^^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
// consecutive repetition
module m_consecutive_repetition;
  sequence s_repetition;
    a [*
//  ^ variable.other.sv
//    ^ punctuation.section.brackets.begin.sv
//     ^ keyword.operator.consecutive-repetition.sv
      2];
//    ^ constant.numeric.integer.sv
//     ^ punctuation.section.brackets.end.sv
//      ^ punctuation.terminator.semicolon.sv
  endsequence
  logic after_consecutive_repetition;
//      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endmodule
//<--------- storage.type.module.sv
