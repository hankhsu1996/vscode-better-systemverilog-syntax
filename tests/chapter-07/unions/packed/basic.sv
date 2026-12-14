// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

  union packed {
//^^^^^ storage.type.union.sv
//      ^^^^^^ storage.modifier.packed.sv
  bit [7:0] v1;
  bit [7:0] v2;
} un;

initial begin
  un.v1 = 8'd140;
  $display(":assert: (%d == 140)", un.v1);
  $display(":assert: (%d == 140)", un.v2);
end

endmodule
