// SYNTAX TEST "source-text.sv"

// Bind statements, with a target scope, instance lists and parameters (23.11)

module bind_host;
  bind uart_rx
//^^^^ keyword.control.bind.sv
//     ^^^^^^^ entity.name.type.sv
    rx_props #(.depth(fifo_n), .idle(8'ha5))
//  ^^^^^^^^ entity.name.type.sv
//              ^^^^^ variable.parameter.sv
//                    ^^^^^^ variable.other.sv
//                              ^^^^ variable.parameter.sv
//                                   ^^^^^ constant.numeric.hex.sv
    u_rx_props(.frame_ok(check_frame(rx.shift, {stop_q, 2'b11})), .*, .baud(clk_div.tick & en));
//  ^^^^^^^^^^ variable.other.sv
//              ^^^^^^^^ variable.parameter.sv
//                       ^^^^^^^^^^^ entity.name.function.sv
//                                   ^^ variable.other.sv
//                                      ^^^^^ variable.other.sv
//                                              ^^^^^^ variable.other.sv
//                                                      ^^^^^ constant.numeric.binary.sv
//                                                                ^^ punctuation.definition.wildcard.sv
//                                                                     ^^^^ variable.parameter.sv
//                                                                          ^^^^^^^ variable.other.sv
//                                                                                  ^^^^ variable.other.sv
//                                                                                       ^ keyword.operator.bitwise.sv
//                                                                                         ^^ variable.other.sv

  bind uart_tx: tx0, tx1 tx_props p_pair(txd, busy, load);
//^^^^ keyword.control.bind.sv
//     ^^^^^^^ entity.name.type.sv
//              ^^^ variable.other.sv
//                   ^^^ variable.other.sv
//                       ^^^^^^^^ entity.name.type.sv
//                                ^^^^^^ variable.other.sv
//                                       ^^^ variable.other.sv
//                                            ^^^^ variable.other.sv
//                                                  ^^^^ variable.other.sv

  bind fifo_ctl level_mon lm((wr_en ^ rd_en), wclk, rclk, count);
//^^^^ keyword.control.bind.sv
//     ^^^^^^^^ entity.name.type.sv
//              ^^^^^^^^^ entity.name.type.sv
//                        ^^ variable.other.sv
//                            ^^^^^ variable.other.sv
//                                  ^ keyword.operator.bitwise.sv
//                                    ^^^^^ variable.other.sv
//                                            ^^^^ variable.other.sv
//                                                  ^^^^ variable.other.sv
//                                                        ^^^^^ variable.other.sv

  bind uart_tx tx_props p_any(txd,busy,load);
//^^^^ keyword.control.bind.sv
//     ^^^^^^^ entity.name.type.sv
//             ^^^^^^^^ entity.name.type.sv
//                      ^^^^^ variable.other.sv
//                            ^^^ variable.other.sv
//                                ^^^^ variable.other.sv
//                                     ^^^^ variable.other.sv

  bind uart_rx: rx1 rx_props #(.depth(4)) p_rx1(.*);
//^^^^ keyword.control.bind.sv
//     ^^^^^^^ entity.name.type.sv
//              ^^^ variable.other.sv
//                  ^^^^^^^^ entity.name.type.sv
//                              ^^^^^ variable.parameter.sv
//                                    ^ constant.numeric.integer.sv
//                                        ^^^^^ variable.other.sv
//                                              ^^ punctuation.definition.wildcard.sv
endmodule

// An extern declaration of a module, interface or program is a header with no
// body (LRM 23.5, A.1.2), at the top level or nested in a module or interface
extern macromodule mm #(parameter W = 4) (input logic [W-1:0] a, output logic y);
//<------ storage.modifier.extern.sv
//     ^^^^^^^^^^^ storage.type.macromodule.sv
//                 ^^ entity.name.type.sv
//                                        ^^^^^ storage.modifier.input.sv
extern interface automatic bus_if (input logic clk);
//     ^^^^^^^^^ storage.type.interface.sv
//               ^^^^^^^^^ storage.modifier.automatic.sv
//                         ^^^^^^ entity.name.type.sv
extern program prog (input logic clk);
//     ^^^^^^^ storage.type.program.sv
//             ^^^^ entity.name.type.sv
extern module pkg_user import pkg::*; (input logic a);
//            ^^^^^^^^ entity.name.type.sv
//                     ^^^^^^ keyword.control.import.sv
module after_externs;
//<------ storage.type.module.sv
//     ^^^^^^^^^^^^^ entity.name.type.sv
  extern module child (input a, output b);
//^^^^^^ storage.modifier.extern.sv
//       ^^^^^^ storage.type.module.sv
//              ^^^^^ entity.name.type.sv
  logic x;
//      ^ meta.module-body.sv variable.other.sv
endmodule
//<--------- storage.type.module.sv

interface outer_if;
  extern module child (input a);
//       ^^^^^^ storage.type.module.sv
//              ^^^^^ entity.name.type.sv
  extern forkjoin task count();
//^^^^^^ storage.modifier.extern.sv
//       ^^^^^^^^ storage.modifier.forkjoin.sv
endinterface
//<------------ storage.type.interface.sv

// A port may name what it connects to with a dot (23.2.2.1)
module explicit_ports (.data(bus), .both({lo, hi}));
//                     ^ meta.port.sv punctuation.definition.named-port.sv
//                      ^^^^ meta.port.sv variable.other.sv
//                           ^^^ meta.port.sv meta.port-reference.sv variable.other.sv
//                                       ^ meta.port.sv meta.port-expression.sv punctuation.section.group.begin.sv
  input bus, lo, hi;
endmodule
//<--------- storage.type.module.sv

// A port of a list without types starts after "(", after "," and at the start
// of a line, also after a comment (23.2.2.1)
module ports_without_types (first, // a comment
//                          ^^^^^ meta.port-reference.sv variable.other.sv
next, {lo, hi});
//<---- meta.port-reference.sv variable.other.sv
//     ^^ meta.port-expression.sv meta.port-reference.sv variable.other.sv
//         ^^ meta.port-expression.sv meta.port-reference.sv variable.other.sv
  input first, next, lo, hi;
endmodule

// The definition of a module declared extern may take its ports with (.*)
// (23.5)
module child (.*);
//            ^^ punctuation.definition.wildcard.sv - meta.port.sv
endmodule

// An array of instances without parameter values (23.3.2)
module array_of_instances;
  child u [1:0] (.a(x), .b(y));
//^^^^^ entity.name.type.sv
//      ^ variable.other.sv
//               ^ punctuation.definition.named-port-connection.sv
endmodule
