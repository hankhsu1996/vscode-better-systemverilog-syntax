// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

int q[$];
int r;

initial begin
  q.push_back(2);
  q.push_back(3);
  q.push_back(4);
  r = q[0];
  q = q[1:$];
  $display(":assert: (%d == 2)", q.size);
  $display(":assert: (%d == 2)", r);
  $display(":assert: (%d == 3)", q[0]);
end

endmodule
