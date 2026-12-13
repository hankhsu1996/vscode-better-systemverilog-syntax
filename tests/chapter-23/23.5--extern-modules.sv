// SYNTAX TEST "source-text.sv"

// Each module is declared extern first, and its definition then takes the
// ports of that declaration with (.*).

extern module crc_step #(parameter type sym_t = logic [7:0], parameter POLY = 'h07)
//<------ storage.modifier.extern.sv
//     ^^^^^^ storage.type.module.sv
//            ^^^^^^^^ entity.name.type.sv
//                       ^^^^^^^^^ storage.modifier.parameter.sv
//                                                           ^^^^^^^^^ storage.modifier.parameter.sv
  (output sym_t crc_out, input sym_t crc_in, input [1:0] mode);
// ^^^^^^ storage.modifier.output.sv
//                       ^^^^^ storage.modifier.input.sv
//                                                            ^ punctuation.terminator.semicolon.sv

module crc_step (.*);
//<------ storage.type.module.sv
//     ^^^^^^^^ entity.name.type.sv
  assign crc_out = mode[0] ? crc_in ^ POLY : crc_in;
endmodule
//<--------- storage.type.module.sv

extern module pad_cell (pad, core, oe, vdd);
//<------ storage.modifier.extern.sv
//     ^^^^^^ storage.type.module.sv
//            ^^^^^^^^ entity.name.type.sv
//                      ^^^ variable.other.sv
//                           ^^^^ variable.other.sv
//                                 ^^ variable.other.sv
//                                     ^^^ variable.other.sv
//                                         ^ punctuation.terminator.semicolon.sv

module pad_cell (.*);
//<------ storage.type.module.sv
  inout pad;
  input core, oe, vdd;
  assign pad = oe ? core : 1'bz;
endmodule
