// SYNTAX TEST "source-text.sv"

// An interface port in an ANSI port list names an interface, or the keyword
// interface, and may select a modport after a dot (25.5, A.2.2.1). A
// terminal of a specify path may name a port of an interface the same way
// (25.6, A.7.3).

module m (bus_if.master bus, interface.slave other, bus_if plain);
//        ^^^^^^ entity.name.type.interface.sv
//              ^ punctuation.accessor.dot.sv
//               ^^^^^^ entity.name.type.sv
//                      ^^^ variable.other.sv
//                           ^^^^^^^^^ storage.type.interface.sv
//                                    ^ punctuation.accessor.dot.sv
//                                     ^^^^^ entity.name.type.sv
//                                           ^^^^^ variable.other.sv
  specify
    (bus.a => bus.b) = 1;
//      ^ punctuation.accessor.dot.sv
//               ^ punctuation.accessor.dot.sv
  endspecify
endmodule
