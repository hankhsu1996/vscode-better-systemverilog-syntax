// SYNTAX TEST "source-text.sv"

// A compiler directive takes a line of its own (22.1) and may stand between
// two tokens of a construct, so each construct below reads as it does without
// it, and the code after it is outside it

// assert property
module m_assert_property;
  assert
//^^^^^^ keyword.control.assert.sv
`define W 8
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
// default clocking reference
module m_default_clocking;
  default
//^^^^^^^ keyword.other.default.sv
`define W 8
    clocking cb_a;
//  ^^^^^^^^ storage.type.clocking.sv
//           ^^^^ variable.other.sv
//               ^ punctuation.terminator.semicolon.sv
  logic after_default_clocking;
//      ^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv - meta.clocking-declaration.sv
endmodule
//<--------- storage.type.module.sv
// extern static constraint
class c_extern_static_constraint;
  extern
//^^^^^^ storage.modifier.extern.sv
`define W 8
    static constraint c1;
//  ^^^^^^ storage.modifier.static.sv
//         ^^^^^^^^^^ storage.type.constraint.sv
//                    ^^ variable.other.sv
//                      ^ punctuation.terminator.semicolon.sv
  int after_extern_static_constraint;
//    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
endclass
//<-------- storage.type.class.sv
// interface class
interface
//<--------- storage.type.interface.sv
`define W 8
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
`define W 8
    interface bus_if vif;
//  ^^^^^^^^^ storage.type.interface.sv
//            ^^^^^^ entity.name.type.sv
//                   ^^^ variable.other.sv
//                      ^ punctuation.terminator.semicolon.sv
  logic after_virtual_interface;
//      ^^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv - meta.interface-body.sv
endmodule
//<--------- storage.type.module.sv - meta.module-body.sv meta.interface-body.sv
// wait fork
module m_wait_fork;
  initial begin
    wait
//  ^^^^ keyword.control.wait.sv
`define W 8
      fork;
//    ^^^^ keyword.control.fork.sv
//        ^ punctuation.terminator.semicolon.sv
    after_wait_fork = 1;
//  ^^^^^^^^^^^^^^^ variable.other.sv - meta.par-block.sv
  end
endmodule
//<--------- storage.type.module.sv
