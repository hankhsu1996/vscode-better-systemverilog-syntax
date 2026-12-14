// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

int s[] = { 10, 10, 3, 20, 20, 10 };
int qi[$];

initial begin
  qi = s.unique_index;
//       ^^^^^^^^^^^^ entity.name.function.sv
  $display(":assert: (%d == 3)", qi.size);
  qi.sort;
//   ^^^^ entity.name.function.sv
  $display(":assert: ((%d == 0) and (%d == 2) and (%d == 3))",
    qi[0], qi[1], qi[2]);
end

endmodule
