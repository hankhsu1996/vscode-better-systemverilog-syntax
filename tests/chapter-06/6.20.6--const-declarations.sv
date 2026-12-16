// SYNTAX TEST "source-text.sv"

// A constant may be declared among the items of a module and in a block
// (6.20.6, A.2.1.3).

module m;
  const int k = 3;
//^^^^^ storage.modifier.const.sv
//      ^^^ storage.type.built-in.sv
//          ^ variable.other.sv
  initial begin
    const int j = 4;
//  ^^^^^ storage.modifier.const.sv
//        ^^^ storage.type.built-in.sv
//            ^ variable.other.sv
  end
endmodule
