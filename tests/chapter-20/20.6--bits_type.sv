// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

typedef struct packed {
  logic val1;
  bit [7:0] val2;
} mystruct;

initial begin
  $display(":assert: (%d == 9)", $bits(mystruct));
//                               ^^^^^ entity.name.function.sv
//                                     ^^^^^^^^ variable.other.sv
end

endmodule
