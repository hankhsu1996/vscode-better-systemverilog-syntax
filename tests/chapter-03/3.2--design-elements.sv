// SYNTAX TEST "source-text.sv"

// Every design element carries a meta scope that names its kind, from the token
// that tells the kind to its closing label. Inside it one scope holds its header
// and one its items. The token after "interface" or "program" tells the kind,
// since an interface class and an anonymous program start with the same
// keyword, so that keyword stands outside both scopes.

  module m (input a);
//^^^^^^ meta.module-declaration.sv meta.module-header.sv storage.type.module.sv
//       ^ meta.module-declaration.sv meta.module-header.sv entity.name.type.sv
    int x;
//  ^^^ meta.module-declaration.sv meta.module-body.sv
  endmodule : m
//^^^^^^^^^ meta.module-declaration.sv storage.type.module.sv - meta.module-body.sv
//            ^ meta.module-declaration.sv entity.name.type.sv

  macromodule mm;
//^^^^^^^^^^^ meta.module-declaration.sv meta.module-header.sv storage.type.macromodule.sv
  endmodule

  interface i (input a);
//^^^^^^^^^ storage.type.interface.sv - meta.interface-declaration.sv meta.interface-header.sv
//          ^ meta.interface-declaration.sv meta.interface-header.sv entity.name.type.sv
    int x;
//  ^^^ meta.interface-declaration.sv meta.interface-body.sv
  endinterface : i
//^^^^^^^^^^^^ meta.interface-declaration.sv storage.type.interface.sv - meta.interface-body.sv
//               ^ meta.interface-declaration.sv entity.name.type.sv
  t_word after_i;
//^^^^^^ - meta.interface-declaration.sv meta.interface-header.sv

  interface /* a comment */ automatic j;
//                          ^^^^^^^^^ meta.interface-declaration.sv meta.interface-header.sv
//                                    ^ meta.interface-declaration.sv meta.interface-header.sv entity.name.type.sv
  endinterface
  t_word w;
//^^^^^^ - meta.interface-declaration.sv meta.interface-header.sv

  program g (input a);
//^^^^^^^ storage.type.program.sv - meta.program-declaration.sv meta.program-header.sv
//        ^ meta.program-declaration.sv meta.program-header.sv entity.name.type.sv
    int x;
//  ^^^ meta.program-declaration.sv meta.program-body.sv
  endprogram : g
//^^^^^^^^^^ meta.program-declaration.sv storage.type.program.sv - meta.program-body.sv
//             ^ meta.program-declaration.sv entity.name.type.sv
  t_word after_g;
//^^^^^^ - meta.program-declaration.sv meta.program-header.sv

  program // a comment
    h;
//  ^ meta.program-declaration.sv meta.program-header.sv entity.name.type.sv
  endprogram
  program k;
//^^^^^^^ storage.type.program.sv - meta.program-declaration.sv
//        ^ meta.program-declaration.sv meta.program-header.sv entity.name.type.sv
  endprogram

  // A comment may touch the closer
  interface touches_i;
  endinterface// a comment
  t_word after_comment_i;
//^^^^^^ - meta.interface-declaration.sv meta.interface-header.sv
  program touches_g;
  endprogram : touches_g/* a comment */
  t_word after_comment_g;
//^^^^^^ - meta.program-declaration.sv meta.program-header.sv

  // A macro may stand for the name, and takes a group after it as its
  // arguments (22.5.1)
  interface `IF_NAME;
//          ^^^^^^^^ meta.interface-declaration.sv meta.interface-header.sv
    int x;
//  ^^^ meta.interface-declaration.sv meta.interface-body.sv
  endinterface
//^^^^^^^^^^^^ meta.interface-declaration.sv storage.type.interface.sv
  program `PG_NAME;
//        ^^^^^^^^ meta.program-declaration.sv meta.program-header.sv
    int x;
//  ^^^ meta.program-declaration.sv meta.program-body.sv - meta.anonymous-program.sv
  endprogram
//^^^^^^^^^^ meta.program-declaration.sv storage.type.program.sv
  program `PG_NAME(8);
//                   ^ meta.program-declaration.sv meta.program-body.sv punctuation.terminator.semicolon.sv
  endprogram
  program `PG_NAME
    ;
//  ^ meta.program-declaration.sv meta.program-body.sv punctuation.terminator.semicolon.sv - meta.anonymous-program.sv
    int x;
//  ^^^ meta.program-declaration.sv meta.program-body.sv - meta.anonymous-program.sv
  endprogram

  // A label pasted from a macro argument ends the declaration
  `define DECLARE_IF(n) \
    interface n``_if; \
    endinterface : n``_if \
    t_word n``_x;
//  ^^^^^^ - meta.interface-declaration.sv
  `define DECLARE_PG(n) \
    program n``_pg; \
    endprogram : n``_pg \
    t_word n``_y;
//  ^^^^^^ - meta.program-declaration.sv

  checker c (input a);
//^^^^^^^ meta.checker-declaration.sv meta.checker-header.sv storage.type.checker.sv
//        ^ meta.checker-declaration.sv meta.checker-header.sv entity.name.type.sv
    int x;
//  ^^^ meta.checker-declaration.sv meta.checker-body.sv
  endchecker : c
//^^^^^^^^^^ meta.checker-declaration.sv storage.type.checker.sv - meta.checker-body.sv
//             ^ meta.checker-declaration.sv entity.name.type.sv

  package p;
//^^^^^^^ meta.package-declaration.sv meta.package-header.sv storage.type.package.sv
//        ^ meta.package-declaration.sv meta.package-header.sv entity.name.namespace.sv
    int x;
//  ^^^ meta.package-declaration.sv meta.package-body.sv
  endpackage : p
//^^^^^^^^^^ meta.package-declaration.sv storage.type.package.sv - meta.package-body.sv
//             ^ meta.package-declaration.sv entity.name.namespace.sv

  primitive u (output y, input a);
//^^^^^^^^^ meta.udp-declaration.sv meta.udp-header.sv storage.type.primitive.sv
//          ^ meta.udp-declaration.sv meta.udp-header.sv entity.name.type.sv
    table
//  ^^^^^ meta.udp-declaration.sv meta.udp-body.sv
      0 : 1 ;
    endtable
  endprimitive : u
//^^^^^^^^^^^^ meta.udp-declaration.sv storage.type.primitive.sv - meta.udp-body.sv
//               ^ meta.udp-declaration.sv entity.name.type.sv

  config cfg;
//^^^^^^ meta.config-declaration.sv meta.config-header.sv storage.type.config.sv
//       ^^^ meta.config-declaration.sv meta.config-header.sv entity.name.type.sv
    design lib.top;
//  ^^^^^^ meta.config-declaration.sv meta.config-body.sv keyword.other.design.sv
  endconfig : cfg
//^^^^^^^^^ meta.config-declaration.sv storage.type.config.sv - meta.config-body.sv
//            ^^^ meta.config-declaration.sv entity.name.type.sv

  // An extern declaration holds the header alone
  extern module em (input a);
//       ^^^^^^ meta.extern-declaration.sv meta.module-header.sv storage.type.module.sv
//              ^^ meta.extern-declaration.sv meta.module-header.sv entity.name.type.sv
  extern interface ei (input a);
//       ^^^^^^^^^ meta.extern-declaration.sv storage.type.interface.sv - meta.interface-header.sv
//                 ^^ meta.extern-declaration.sv meta.interface-header.sv entity.name.type.sv
  extern program ep (input a);
//       ^^^^^^^ meta.extern-declaration.sv storage.type.program.sv - meta.program-header.sv
//               ^^ meta.extern-declaration.sv meta.program-header.sv entity.name.type.sv
  extern primitive eu (output y, input a);
//                 ^^ meta.extern-declaration.sv meta.udp-header.sv entity.name.type.sv
  extern interface
    ei_next_line (input a);
//  ^^^^^^^^^^^^ meta.extern-declaration.sv meta.interface-header.sv entity.name.type.sv
  extern program
    ep_next_line (input a);
//  ^^^^^^^^^^^^ meta.extern-declaration.sv meta.program-header.sv entity.name.type.sv
  extern interface `EI_NAME;
//                 ^^^^^^^^ meta.extern-declaration.sv meta.interface-header.sv
  extern program `EP_NAME;
//               ^^^^^^^^ meta.extern-declaration.sv meta.program-header.sv
  int after_extern;
//^^^ - meta.extern-declaration.sv meta.interface-body.sv meta.program-body.sv

  module outer;
    interface inner;
//            ^^^^^ meta.module-body.sv meta.interface-declaration.sv meta.interface-header.sv entity.name.type.sv
    endinterface
    program nested;
//          ^^^^^^ meta.module-body.sv meta.program-declaration.sv meta.program-header.sv entity.name.type.sv
    endprogram
    int y;
//  ^^^ meta.module-body.sv - meta.program-declaration.sv meta.interface-declaration.sv
  endmodule
