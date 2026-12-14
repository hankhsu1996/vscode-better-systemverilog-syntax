// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

  union {
//^^^^^ storage.type.union.sv
//      ^ punctuation.section.braces.begin.sv
    bit [7:0] v1;
//            ^^ meta.struct-body.sv variable.other.sv
    bit [3:0] v2;
//            ^^ meta.struct-body.sv variable.other.sv
  } un;
//^ meta.struct.sv punctuation.section.braces.end.sv
//  ^^ variable.other.sv - meta.struct.sv

initial begin
  un.v1 = 8'd140;
//^^ variable.other.sv
//  ^ punctuation.accessor.dot.sv
//   ^^ variable.other.sv
  $display(":assert: (%d == 140)", un.v1);
  $display(":assert: (%d == 12)", un.v2);
end

endmodule
