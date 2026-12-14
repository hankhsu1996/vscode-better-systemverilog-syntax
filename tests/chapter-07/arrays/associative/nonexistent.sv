// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

int arr [ int ];
int r;

initial begin
  arr[10] = 10;
  $display(":assert: (%d == 1)", arr.size);

  // access nonexistent element
  $display(":re: BEGIN:ARRAY_NONEXISTENT");
  r = arr[9];
  $display(":re: END");
end

endmodule
