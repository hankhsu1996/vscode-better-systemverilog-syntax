// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

int q[$];

initial begin
  q.push_front(2);
//  ^^^^^^^^^^ entity.name.function.sv
  q.push_front(3);
  q.push_front(4);
  $display(":assert: (%d == 3)", q.size);
  $display(":assert: (%d == 4)", q[0]);
end

endmodule
