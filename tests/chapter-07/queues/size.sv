// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

int q[$];

initial begin
  $display(":assert: (%d == 0)", q.size);
//                                 ^^^^ entity.name.function.sv
end

endmodule
