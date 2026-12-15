// SYNTAX TEST "source-text.sv"

// An "interface" or a "program" alone ends at the next keyword, after "extern"
// too. An interface, a program or an interface class without its closer ends
// at the closer of the block around it. An interface or a program also ends at
// a design element it cannot hold, such as a module, and an interface still
// holds a program. A header without its ";" ends at the next item or design
// element, and no header starts again after it. A config header without its
// ";" ends at the first item of the config.

  interface
  module after_interface;
//^^^^^^ storage.type.module.sv - meta.interface-declaration.sv
//                      ^ - meta.interface-body.sv
  endmodule

  program
  module after_program;
//^^^^^^ storage.type.module.sv - meta.program-declaration.sv
//                    ^ - meta.program-body.sv
  endmodule

  module holds_interface;
    interface no_endinterface;
      int x;
  endmodule
//^^^^^^^^^ meta.module-declaration.sv storage.type.module.sv - meta.interface-declaration.sv meta.interface-body.sv
  int after_module_1;
//^^^ - meta.module-declaration.sv meta.interface-declaration.sv

  module holds_program;
    program no_endprogram;
      int x;
  endmodule
//^^^^^^^^^ meta.module-declaration.sv storage.type.module.sv - meta.program-declaration.sv meta.program-body.sv
  int after_module_2;
//^^^ - meta.module-declaration.sv meta.program-declaration.sv

  package holds_interface_class;
    interface class no_endclass;
      pure virtual function void f();
  endpackage
//^^^^^^^^^^ storage.type.package.sv - meta.interface-class-declaration.sv meta.interface-class-body.sv
  int after_package;
//^^^ - meta.package-declaration.sv meta.interface-class-declaration.sv

  interface no_semicolon_i
  module after_header_i;
//^^^^^^ storage.type.module.sv - meta.interface-declaration.sv
//       ^^^^^^^^^^^^^^ meta.module-header.sv entity.name.type.sv - meta.interface-header.sv
  endmodule

  interface no_endinterface_at_top;
  module after_body_i;
//^^^^^^ storage.type.module.sv - meta.interface-declaration.sv meta.interface-body.sv
  endmodule
  interface holds_program_i;
    program inner_g;
    endprogram
    int x;
//  ^^^ meta.interface-declaration.sv meta.interface-body.sv
  endinterface

  extern interface
  function void f();
//^^^^^^^^ meta.extern-declaration.sv meta.function-prototype.sv storage.type.function.sv
  int after_extern;
//^^^ - meta.extern-declaration.sv

  interface no_semicolon_items_i
    always_comb x = y;
//              ^ - meta.interface-header.sv
  endinterface

  program no_semicolon_items_g
    initial x = 1;
//          ^ - meta.program-header.sv
  endprogram

  config no_semicolon
    design lib.top;
//  ^^^^^^ meta.config-declaration.sv meta.config-body.sv keyword.other.design.sv - meta.config-header.sv
  endconfig
