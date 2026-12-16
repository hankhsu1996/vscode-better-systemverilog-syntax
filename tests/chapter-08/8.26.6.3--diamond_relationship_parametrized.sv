// SYNTAX TEST "source-text.sv"

// Encoder#(int) and Encoder#(real) are two different interface classes, so
// Bridge meets two copies of push and SYM and no diamond merges them.

module codec_lib;
  interface class Encoder #(type SYM = byte);
    pure virtual function bit push(SYM s);
  endclass

  interface class FloatLink extends Encoder#(real);
//                                           ^^^^ storage.type.built-in.sv
    pure virtual function int lanes();
  endclass

  interface class WideLink extends Encoder#(int);
//                                          ^^^ storage.type.built-in.sv
    pure virtual task train();
  endclass

  interface class Bridge extends WideLink, FloatLink;
    pure virtual function void reset_all();
  endclass
endmodule
