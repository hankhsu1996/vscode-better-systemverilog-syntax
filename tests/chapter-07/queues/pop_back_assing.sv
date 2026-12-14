// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

int q[$];
int r;

initial begin
  q = { 2, 3, 4 };
  r = q[$];
  q = q[0:$-1]; // void'(q.pop_back()) or q.delete(q.size-1)
//     ^^^^^^^ meta.dimension.sv
//        ^ constant.numeric.dollar.sv
//         ^ keyword.operator.arithmetic.sv
//          ^ constant.numeric.integer.sv
  $display(":assert: (%d == 2)", q.size);
  $display(":assert: (%d == 4)", r);
end

endmodule
