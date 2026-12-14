// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

int q[$];

initial begin
  q.insert(0, 1);
//  ^^^^^^ entity.name.function.sv
  $display(":assert: (%d == 1)", q.size);
  $display(":assert: (%d == 1)", q[0]);
end

endmodule
