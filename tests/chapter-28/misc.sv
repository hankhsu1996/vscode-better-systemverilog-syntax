// SYNTAX TEST "source-text.sv"

// A gate or switch type is a primitive the language provides, so it is the
// type of its instances, as a built-in data type is the type of a variable
module gate_types (inout wire a, b, c, d);
  and g1 (a, b, c);
//^^^ storage.type.built-in.sv
//    ^^ variable.other.sv
  buf g2 (a, b);
//^^^ storage.type.built-in.sv
  bufif0 g3 (a, b, c);
//^^^^^^ storage.type.built-in.sv
  nmos g4 (a, b, c);
//^^^^ storage.type.built-in.sv
  cmos g5 (a, b, c, d);
//^^^^ storage.type.built-in.sv
  tran g6 (a, b);
//^^^^ storage.type.built-in.sv
  tranif1 g7 (a, b, c);
//^^^^^^^ storage.type.built-in.sv
  pullup g8 (a);
//^^^^^^ storage.type.built-in.sv
  pulldown g9 (b);
//^^^^^^^^ storage.type.built-in.sv
//             ^ variable.other.sv
endmodule
