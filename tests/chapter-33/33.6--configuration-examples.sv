// SYNTAX TEST "source-text.sv"

// A video pipeline whose scaler and decoder come from the netlist while the
// encoder keeps its own configuration.

config video_mix;
  design rtl.video_top;
//^^^^^^ keyword.other.design.sv
  cell scaler use gates.scaler;
//^^^^ keyword.other.cell.sv
//     ^^^^^^ entity.name.type.sv
//            ^^^ keyword.other.use.sv
//                ^^^^^ entity.name.type.sv
//                     ^ punctuation.accessor.dot.sv
//                      ^^^^^^ entity.name.type.sv
//                            ^ punctuation.terminator.semicolon.sv
  instance video_top.dec liblist gates rtl;
//                       ^^^^^^^ keyword.other.liblist.sv
  instance video_top.enc use rtl.enc_cfg:config;
//                       ^^^ keyword.other.use.sv
//                           ^^^ entity.name.type.sv
//                              ^ punctuation.accessor.dot.sv
//                               ^^^^^^^ entity.name.type.sv
//                                      ^ punctuation.separator.colon.sv
//                                       ^^^^^^ keyword.other.config.sv
//                                             ^ punctuation.terminator.semicolon.sv
  default liblist rtl;
endconfig

config enc_cfg;
  design rtl.encoder;
  default liblist gates;
//^^^^^^^ keyword.other.default.sv
endconfig
