// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

  struct packed {
//^^^^^^ storage.type.struct.sv
//       ^^^^^^ storage.modifier.packed.sv
  bit [3:0] lo;
//^^^ storage.type.built-in.sv
//    ^^^^^ meta.dimension.sv
//          ^^ variable.other.sv
  bit [3:0] hi;
} p1;

initial begin
  p1 = 8'h5a;
  $display(":assert: ('%h' == '5a')", p1);
  $display(":assert: (('%h' == 'a') and ('%h' == '5'))", p1.hi, p1.lo);
//                                                       ^^ variable.other.sv
//                                                         ^ punctuation.accessor.dot.sv
//                                                          ^^ variable.other.sv
end

endmodule
