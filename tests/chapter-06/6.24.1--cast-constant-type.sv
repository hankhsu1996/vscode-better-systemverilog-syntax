// SYNTAX TEST "source-text.sv"

// The casting type may be a constant, such as a parameter that gives the
// width, as well as a type or const (6.24.1, A.8.4).

module m;
  initial begin
    w = WIDTH'(x);
//      ^^^^^ variable.other.constant.sv
//           ^ punctuation.definition.casting.sv
    y = word'(x);
//      ^^^^ entity.name.type.sv
    z = const'(x);
//      ^^^^^ storage.modifier.const.sv
//           ^ punctuation.definition.casting.sv
  end
endmodule
