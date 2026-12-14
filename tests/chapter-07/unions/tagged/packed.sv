// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

union tagged packed {
//           ^^^^^^ storage.modifier.packed.sv
  bit [6:0] v1;
  bit [6:0] v2;
} un;

initial begin
  un = tagged v2 (10);
  un = tagged v1 (85); // 101_0101
  $display(":assert: ('%b' == 'v1:1010101'", un);
end

endmodule
