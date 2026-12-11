// SYNTAX TEST "source-text.sv"

module Test;
  myinterface #(100) scalar1(), vector[9:0]();
//^^^^^^^^^^^ entity.name.type.sv
//            ^ punctuation.definition.parameter-assignment-or-delay.sv
//              ^^^ constant.numeric.integer.sv
//                   ^^^^^^^ variable.other.sv
//                              ^^^^^^ variable.other.sv
//                                    ^^^^^ meta.dimension.sv

  myinterface #() scalar1(   ), vector[9:0]();

  initial
    d = op(.x(a), .y(b), .z(c));
endmodule


// Interface instantiation outside of a module
// (Invalid in SystemVerilog, but should still be highlighted correctly,
// as the code might be part of macros or other preprocessor directives)
  my_if my_if;
//^^^^^ entity.name.type.sv
//      ^^^^^ variable.other.sv
  my_if my_if (clk);
//^^^^^ entity.name.type.sv
//      ^^^^^ variable.other.sv
//             ^^^ variable.other.sv

// A virtual interface type takes parameter values (A.2.2.1), which are not a
// delay
module virtual_interface_with_parameters;
  virtual bus_if #(8) v;
//               ^ - meta.delay3.sv
//                    ^ variable.other.sv
  virtual bus_if #(
    8) w;
//  ^ - meta.delay3.sv
//     ^ variable.other.sv
endmodule
