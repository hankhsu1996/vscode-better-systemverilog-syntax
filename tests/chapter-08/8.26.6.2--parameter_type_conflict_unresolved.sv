// SYNTAX TEST "source-text.sv"

// Codec inherits the type parameter SYM from both Encoder and Decoder and
// declares no SYM of its own, which is an error.

module codec_lib;
  interface class Encoder #(type SYM = byte);
//                        ^^^^^^^^^^^^^^^^^^ meta.parameter-port-list.sv
//                          ^^^^ storage.type.type.sv
//                               ^^^ entity.name.type.sv
//                                   ^ keyword.operator.assignment.sv
//                                     ^^^^ storage.type.built-in.sv
    pure virtual function bit push(SYM s);
//                                 ^^^ entity.name.type.sv
//                                     ^ variable.other.sv
  endclass

  interface class Decoder #(type SYM = byte);
    pure virtual task pull(output SYM s);
  endclass

  interface class Codec #(type ELEM = shortint) extends Decoder#(ELEM), Encoder#(ELEM);
//                      ^^^^^^^^^^^^^^^^^^^^^^^ meta.parameter-port-list.sv
//                        ^^^^ storage.type.type.sv
//                             ^^^^ entity.name.type.sv
//                                  ^ keyword.operator.assignment.sv
//                                    ^^^^^^^^ storage.type.built-in.sv
//                                              ^^^^^^^ storage.modifier.extends.sv
//                                                      ^^^^^^^ entity.name.type.sv
//                                                               ^^^^ variable.other.constant.sv
//                                                                               ^^^^ variable.other.constant.sv
    pure virtual function void flush();
  endclass
endmodule
