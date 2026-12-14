// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

int arr [ int ];

initial begin
  $display(":assert: (%d == 0)", arr.size);
  arr[10] = 10;
//^^^ variable.other.sv
//   ^^^ meta.dimension.sv
//        ^ keyword.operator.assignment.sv
//          ^^ constant.numeric.integer.sv
  $display(":assert: (%d == 1)", arr.size);
end

endmodule
