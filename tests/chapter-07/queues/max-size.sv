// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

int q[$:5];

initial begin
  q.push_back(0);
  q.push_back(1);
  q.push_back(2);
  q.push_back(3);
  q.push_back(4);
  q.push_back(5);
  $display(":assert: (%d == 6)", q.size);

  // should issue warning
  q.push_back(6);
  $display(":assert: (%d == 6)", q.size);
end

endmodule
