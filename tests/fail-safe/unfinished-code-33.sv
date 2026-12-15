// SYNTAX TEST "source-text.sv"

// A declaration left without its closer ends at the next design element that
// its kind cannot hold (A.1), such as a module after a package. A header left
// without its ";" ends at any design element. A keyword that may also start
// something the kind holds, such as the interface of an interface class in a
// class, does not end it, and nor does one inside a region that an earlier
// token opened, such as the interface of a virtual interface.

  module no_endmodule;
    logic a;
  package after_module;
//^^^^^^^ storage.type.package.sv - meta.module-declaration.sv
//        ^^^^^^^^^^^^ entity.name.namespace.sv
  endpackage
//^^^^^^^^^^ storage.type.package.sv - meta.module-declaration.sv

  package no_endpackage;
    int a;
  module after_package;
//^^^^^^ storage.type.module.sv - meta.package-declaration.sv
    always_ff @(posedge clk) q <= d;
//  ^^^^^^^^^ keyword.control.always_ff.sv
  endmodule
//^^^^^^^^^ storage.type.module.sv - meta.package-declaration.sv

  checker no_endchecker;
    bit a;
  module after_checker;
//^^^^^^ storage.type.module.sv - meta.checker-declaration.sv
//       ^^^^^^^^^^^^^ entity.name.type.sv
  endmodule
//^^^^^^^^^ storage.type.module.sv - meta.checker-declaration.sv

  checker no_endchecker_i;
  interface after_checker_i;
//^^^^^^^^^ storage.type.interface.sv - meta.checker-declaration.sv
  endinterface
//^^^^^^^^^^^^ storage.type.interface.sv - meta.checker-declaration.sv

  class no_endclass_1;
    int a;
  module after_class;
//^^^^^^ storage.type.module.sv - meta.class-declaration.sv
  endmodule
//^^^^^^^^^ storage.type.module.sv - meta.class-declaration.sv

  class no_endclass_2;
  program after_class_g;
//^^^^^^^ storage.type.program.sv - meta.class-declaration.sv
  endprogram

  class no_endclass_3;
  checker after_class_k;
//^^^^^^^ storage.type.checker.sv - meta.class-declaration.sv
  endchecker

  interface class no_endclass_ic;
    pure virtual function void f();
  module after_interface_class;
//^^^^^^ storage.type.module.sv - meta.interface-class-declaration.sv
  endmodule
//^^^^^^^^^ storage.type.module.sv - meta.interface-class-declaration.sv

  interface class no_endclass_ic_2;
  interface after_interface_class_i;
//^^^^^^^^^ storage.type.interface.sv - meta.interface-class-declaration.sv
//          ^^^^^^^^^^^^^^^^^^^^^^^ meta.interface-header.sv entity.name.type.sv
  endinterface

  config no_endconfig;
    design lib.top;
  module after_config;
//^^^^^^ storage.type.module.sv - meta.config-declaration.sv
  endmodule
//^^^^^^^^^ storage.type.module.sv - meta.config-declaration.sv

  config no_endconfig_2;
    design lib.top;
  config after_config_g;
//^^^^^^ storage.type.config.sv
//       ^^^^^^^^^^^^^^ meta.config-header.sv entity.name.type.sv - meta.config-body.sv
  endconfig

  package no_semicolon_p
  module after_header_p;
//^^^^^^ storage.type.module.sv - meta.package-declaration.sv
//       ^^^^^^^^^^^^^^ meta.module-header.sv entity.name.type.sv - meta.package-header.sv
  endmodule

  class no_semicolon_c
  module after_header_c;
//^^^^^^ storage.type.module.sv - meta.class-declaration.sv
//       ^^^^^^^^^^^^^^ meta.module-header.sv entity.name.type.sv - meta.class-header.sv
  endmodule

  class no_semicolon_extends extends base
  module after_extends;
//^^^^^^ storage.type.module.sv - meta.class-declaration.sv
//       ^^^^^^^^^^^^^ meta.module-header.sv entity.name.type.sv - meta.class-header.sv
  endmodule

  class no_semicolon_implements implements ic
  module after_implements;
//^^^^^^ storage.type.module.sv - meta.class-declaration.sv
//       ^^^^^^^^^^^^^^^^ meta.module-header.sv entity.name.type.sv - meta.class-header.sv
  endmodule

  interface class no_semicolon_ic
  module after_header_ic;
//^^^^^^ storage.type.module.sv - meta.interface-class-declaration.sv
//       ^^^^^^^^^^^^^^^ meta.module-header.sv entity.name.type.sv - meta.interface-class-header.sv
  endmodule

  interface class no_semicolon_ic_extends extends base_ic
  module after_ic_extends;
//^^^^^^ storage.type.module.sv - meta.interface-class-declaration.sv
//       ^^^^^^^^^^^^^^^^ meta.module-header.sv entity.name.type.sv - meta.interface-class-header.sv
  endmodule

  checker no_semicolon_k
  module after_header_k;
//^^^^^^ storage.type.module.sv - meta.checker-declaration.sv
//       ^^^^^^^^^^^^^^ meta.module-header.sv entity.name.type.sv - meta.checker-header.sv
  endmodule

  config no_semicolon_g
  module after_header_g;
//^^^^^^ storage.type.module.sv - meta.config-declaration.sv
//       ^^^^^^^^^^^^^^ meta.module-header.sv entity.name.type.sv - meta.config-header.sv
  endmodule

  module holds_elements;
    interface inner_i;
    endinterface
    program inner_g;
    endprogram
    checker inner_k;
    endchecker
    module inner_m;
    endmodule
    logic after_elements;
//  ^^^^^ meta.module-declaration.sv meta.module-body.sv
  endmodule

  package holds_items;
    interface class inner_ic;
    endclass
    program;
    endprogram
    checker inner_pk;
    endchecker
    int after_items;
//  ^^^ meta.package-declaration.sv meta.package-body.sv
  endpackage

  class holds_interface_class;
    interface class inner_cic;
    endclass
    int after_member;
//  ^^^ meta.class-declaration.sv meta.class-body.sv
  endclass

  checker holds_checker;
    checker inner_kk;
    endchecker
    virtual
      interface bus_if vif;
    bit after_inner;
//  ^^^ meta.checker-declaration.sv meta.checker-body.sv
  endchecker

  config holds_use_config;
    design lib.top;
    instance top.u use lib.cfg : config;
    default liblist lib;
//  ^^^^^^^ meta.config-declaration.sv meta.config-body.sv
  endconfig
