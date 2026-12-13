// SYNTAX TEST "source-text.sv"

// Codec inherits the type parameter SYM from both Encoder and Decoder, and
// settles the clash by declaring a SYM of its own.

module codec_lib;
  interface class Decoder #(type SYM = byte);
    pure virtual task pull(output SYM s);
  endclass

  interface class Encoder #(type SYM = byte, int LANES = 2);
    pure virtual function bit push(SYM s, int lane);
  endclass

  interface class Codec #(type ELEM = shortint) extends Encoder#(ELEM, 4), Decoder#(ELEM);
//                                              ^^^^^^^ storage.modifier.extends.sv
//                                                      ^^^^^^^ entity.name.type.sv
//                                                                         ^^^^^^^ entity.name.type.sv
    pure virtual function void flush();
    typedef ELEM SYM;
//  ^^^^^^^ keyword.control.typedef.sv
//          ^^^^ entity.name.type.sv
//               ^^^ entity.name.type.sv
  endclass
//^^^^^^^^ storage.type.class.sv
endmodule
