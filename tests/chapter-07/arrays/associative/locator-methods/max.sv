// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

int s[] = { 10, 20, 2, 11, 5 };
int qi[$];

initial begin
  qi = s.max;
//       ^^^ entity.name.function.sv
  $display(":assert: (%d == 1)", qi.size);
  $display(":assert: (%d == 20)", qi[0]);
end

endmodule
