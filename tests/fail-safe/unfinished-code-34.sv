// SYNTAX TEST "source-text.sv"

// A name left alone on its line starts an instance or a declaration, which
// ends at the keyword of the next item or at the closer of the block. A bind
// left without its instance takes no name after it as a type.

module m;
  child
  always_comb y = x;
//^^^^^^^^^^^ keyword.control.always_comb.sv - meta.data-declaration-or-module-instantiation.sv
  bind tgt
  assign a = b;
//       ^ - entity.name.type.sv
  child
  endmodule
//^^^^^^^^^ storage.type.module.sv - meta.data-declaration-or-module-instantiation.sv
