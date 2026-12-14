// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

int q[$];

initial begin
  q = { 1, 2, 3, 4 };
  q = { q[0:1], 10, q[2:$] }; // q.insert(2, 10)
//    ^^^^^^^^^^^^^^^^^^^^^^ meta.concatenation.sv
//       ^^^^^ meta.dimension.sv
//              ^^ constant.numeric.integer.sv
//                   ^^^^^ meta.dimension.sv
//                    ^ constant.numeric.integer.sv
//                      ^ constant.numeric.dollar.sv
  $display(":assert: (%d == 5)", q.size);
  $display(":assert: (%d == 10)", q[2]);
end

endmodule
