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
  $display(":assert: (%d == 3)", q.size);
  q.delete(0);
//  ^^^^^^ entity.name.function.sv
  $display(":assert: (%d == 2)", q.size);
  q.delete;
  $display(":assert: (%d == 0)", q.size);
end

endmodule
