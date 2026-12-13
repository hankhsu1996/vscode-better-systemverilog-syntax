// SYNTAX TEST "source-text.sv"

// Two configurations of a cache, one for simulation and one for the netlist.
// Each picks libraries for its instances and sets their parameters.

config cache_sim;
//<------ storage.type.config.sv
//     ^^^^^^^^^ entity.name.type.sv
  localparam WAYS = 4;
//^^^^^^^^^^ storage.modifier.localparam.sv
//           ^^^^ variable.other.constant.sv
  design work.cache_tb;
//^^^^^^ keyword.other.design.sv
//       ^^^^ entity.name.type.sv
//           ^ punctuation.accessor.dot.sv
//            ^^^^^^^^ entity.name.type.sv
  default liblist beh work;
//^^^^^^^ keyword.other.default.sv
//        ^^^^^^^ keyword.other.liblist.sv
//                ^^^ entity.name.type.sv
//                    ^^^^ entity.name.type.sv
  instance cache_tb.mon liblist vip;
//^^^^^^^^ keyword.other.instance.sv
//         ^^^^^^^^ variable.other.sv
//                 ^ punctuation.accessor.dot.sv
//                  ^^^ variable.other.sv
//                      ^^^^^^^ keyword.other.liblist.sv
//                              ^^^ entity.name.type.sv
  instance cache_tb.dut use #(.SETS(256), .ASSOC(WAYS));
//                      ^^^ keyword.other.use.sv
//                          ^ punctuation.definition.parameter-assignment-or-delay.sv
//                           ^ punctuation.section.group.begin.sv
//                            ^^^^^^^^^^ meta.named-parameter-assignment.sv
//                                                    ^ punctuation.section.group.end.sv
  instance cache_tb.dut.tags use #(.ROWS(cache_tb.dut.SETS));
  instance cache_tb.dut.data use #();  // the data array keeps every
                                       // default it declares
endconfig : cache_sim
//<--------- storage.type.config.sv
//        ^ punctuation.separator.colon.sv
//          ^^^^^^^^^ entity.name.type.sv

config cache_gates;
  design syn.cache;
  instance cache.ctrl use syn.ctrl_impl:config;
//                    ^^^ keyword.other.use.sv
//                        ^^^ entity.name.type.sv
//                           ^ punctuation.accessor.dot.sv
//                            ^^^^^^^^^ entity.name.type.sv
//                                     ^ punctuation.separator.colon.sv
//                                      ^^^^^^ keyword.other.config.sv
  default liblist syn rtl;
  instance cache.ctrl.fsm liblist rtl;
  instance cache use #(.ECC()); // only ECC goes back to its default
endconfig
