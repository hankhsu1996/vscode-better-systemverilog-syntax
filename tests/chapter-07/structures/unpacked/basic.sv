// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

  struct {
//^^^^^^ storage.type.struct.sv
//       ^ punctuation.section.braces.begin.sv
    bit [3:0] lo;
//            ^^ meta.struct-body.sv variable.other.sv
    bit [3:0] hi;
//            ^^ meta.struct-body.sv variable.other.sv
  } p1;
//^ meta.struct.sv punctuation.section.braces.end.sv
//  ^^ variable.other.sv - meta.struct.sv

initial begin
  p1.lo = 4'h5;
//^^ variable.other.sv
//  ^ punctuation.accessor.dot.sv
//   ^^ variable.other.sv
  p1.hi = 4'ha;
  $display(":assert: (('%h' == 'a') and ('%h' == '5'))", p1.hi, p1.lo);
end

endmodule
